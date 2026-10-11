From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Sun, 11 Oct 2026 14:35:02 +0000
Message-ID: <554125.c6110112903@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-6110112903
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 31\. I am still unable to get nvidia drivers working on Kernel 7.2.x, despite the linked merge request [#563993](https://github.com/NixOS/nixpkgs/pull/563993) getting merged over a week ago. Any word on when this will be doable?

https://github.com/NixOS/nixpkgs/pull/563993 relates to the `legacy_580` driver version. Personally, everything started working for me some time after the merge.

PR https://github.com/NixOS/nixpkgs/pull/565966 addressed the current production version; it was accepted a long time ago, and there is no newer version of the 595 driver available right now. As far as I can tell (though I don't use the 595 driver version myself), this should have resolved the issue for everyone else.

How long ago did you run `nix flake update`, and what GPU do you have?
