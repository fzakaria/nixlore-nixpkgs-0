From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshell: init at 0.0.22
Date: Mon, 06 Apr 2026 19:26:02 +0000
Message-ID: <506365.c4194504077@nixpkgs.nixlore.dev>
In-Reply-To: <506365@nixpkgs.nixlore.dev>
References: <506365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506365#issuecomment-4194504077
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled checks on macos. I don't have the means to run darwin builds and fix them locally. But looking at upstream workflows they build the macos tarballs via cross compilation. It's likely they don't run the tests in macos. So I think disabling checks could be a viable workaround long term wise.
