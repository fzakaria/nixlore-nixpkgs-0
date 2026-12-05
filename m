From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stats: 3.0.21 -> 3.1.2, fix missing English localization
Date: Sat, 05 Dec 2026 09:34:31 +0000
Message-ID: <597448.c7435747842@nixpkgs.nixlore.dev>
In-Reply-To: <597448@nixpkgs.nixlore.dev>
References: <597448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597448#issuecomment-7435747842
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@4evy Thanks for catching this! Added -maxdepth 1 and confirmed it fixes the missing translations in both the setup wizard and the dashboard.
