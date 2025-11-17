From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: copy signatures into container
Date: Mon, 17 Nov 2025 03:58:26 +0000
Message-ID: <427694.c3539853818@nixpkgs.nixlore.dev>
In-Reply-To: <427694@nixpkgs.nixlore.dev>
References: <427694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427694#issuecomment-3539853818
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing is signatures are not available in the sandbox. I assume this runs only for `streamLayeredImage`?

the current implementation is not limited to streamLayeredImage and it runs with buildImage as well.

> Could you add a NixOS vm test for this feature? We have a bunch in `nixosTests.docker-tools`. You may want to disable the rest while you work on the new test.

@jhol @roberth I added tests to cover this and added support for sandbox=relaxed as well. Would it be possible to get this into 25.11 please?
