From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc: All null bytes for regular files in etc overlay
Date: Fri, 11 Sep 2026 11:51:32 +0000
Message-ID: <556559.c5634003294@nixpkgs.nixlore.dev>
In-Reply-To: <556559@nixpkgs.nixlore.dev>
References: <556559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556559#issuecomment-5634003294
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The metadata image only includes the metadata. The actual files are stored in the basedir. Just mounting the metadata image then of course means that you won't be able to access these files. Have you tried running an actual system? You'd see that you can access the files. We have tests that prove this. Closing this. 

If you find a bug with a running system, of course feel free to open a new issue.
