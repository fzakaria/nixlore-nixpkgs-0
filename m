From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox: 156.0.1 -> 157.0; 153.3.0esr -> 153.4.0esr; drop 140esr
Date: Mon, 28 Sep 2026 21:43:05 +0000
Message-ID: <567873.c5879290441@nixpkgs.nixlore.dev>
In-Reply-To: <567873@nixpkgs.nixlore.dev>
References: <567873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567873#issuecomment-5879290441
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain Firefox for the last five years, and I've always yanked EOL versions when they hit their due date, so this dependency feels new. I think an insecure marked 140esr binary release is your only option, given that 140esr fails to build since the last glibc update.

8594a5e0d89f0c168872669ef00521b03f2912e1
