From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: curl-impersonate-ff
Date: Sat, 11 Oct 2025 21:50:21 +0000
Message-ID: <450649.c3393680863@nixpkgs.nixlore.dev>
In-Reply-To: <450649@nixpkgs.nixlore.dev>
References: <450649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450649#issuecomment-3393680863
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we have `curl-impersonate-chrome` *and* `curl-impersonate-ff` if the former is newer and can impersonate both browsers?

Because it only became able to do so in the latest release (and I'm not sure if it can impersonate FF properly still since they use the patched chrome version for it).
