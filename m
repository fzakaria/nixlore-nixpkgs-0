From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Sat, 27 Sep 2025 12:57:34 +0000
Message-ID: <441161.c3341690793@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3341690793
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution @gabyx, this is really awesome.

I'm not happy putting this in an example folder next to the NixOS module, you could kill two birds with one stone by turning this into a NixOS test. That way we can ensure that it still works and also have it at a place we people we look for it. As this would also require setting up a working GitLab instance inside the NixOS test, this would make the whole thing quite a bit more complex.

Maybe could just a [wiki](https://wiki.nixos.org) page, that way it will be discoverable and would require writing such a complex NixOS test.

Where do you want to take this? :)
