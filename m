From: "awariac" <awariac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivado: add vivado package
Date: Thu, 19 Nov 2026 12:34:14 +0000
Message-ID: <573308.c7009253147@nixpkgs.nixlore.dev>
In-Reply-To: <573308@nixpkgs.nixlore.dev>
References: <573308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573308#issuecomment-7009253147
X-GitHub-Login: awariac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we checked and unfortunately it wont work with gtk3.
I see the point of deprecating gtk2, at the same time this is significant piece of software, widely used for FPGA work, that cannot be substituted in many cases. I believe its inclusion would be beneficial for nixpkgs users, that are currently using some workaround to run it (at least i know of multiple cases like that).

I will check if the gtk situation improved in `2026.1` version. Even if it would, I would still commit a `2025.2` version to nixpkgs first, so it can be easily referenced from nixpkgs tarball. It is often needed to use an older version of Vivado (*for many reasons that shouldn't exist*), and it would be convenient to be able to reference that.
If they still use `gtk2` in newest version, well, the decision is yours.
