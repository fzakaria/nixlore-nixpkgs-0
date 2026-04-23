From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 12:13:57 +0000
Message-ID: <512735.c4304254630@nixpkgs.nixlore.dev>
In-Reply-To: <512735@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4304254630
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The staging part is a FOD, but there is a non-staging part, which is not a FOD.
And since both use the same file for their logic, it leads to a rebuild...
I have proposed some solutions to this rebuild issue, but have not pushed for them too strong.

(e.g. separating files or ditching the non-staging part completely and moving it into the setup hook)
