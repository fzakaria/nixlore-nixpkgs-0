From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] televido: drop
Date: Thu, 03 Dec 2026 00:00:12 +0000
Message-ID: <596736.r6161266309@nixpkgs.nixlore.dev>
In-Reply-To: <596736@nixpkgs.nixlore.dev>
References: <596736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596736#pullrequestreview-6161266309
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm the [build failure](https://hydra.nixos.org/build/354830576), the existence of the depreaction note and that the throw seems to do its job.

Thanks for taking care of this!

We should either mark it as broken on 26.11 or personally i think propagating this drop to 26.11 also should be okay given that it never worked with 26.11 and marking it as broken is more work. I'll try to get an answer on that.

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
