From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: disable playwright/libgbm on platforms where libdrm is unsupported
Date: Wed, 29 Apr 2026 23:24:23 +0000
Message-ID: <514885.c4348223810@nixpkgs.nixlore.dev>
In-Reply-To: <514885@nixpkgs.nixlore.dev>
References: <514885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514885#issuecomment-4348223810
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing, looks good to me. Ran `nix run 'nixpkgs#nixpkgs-review' -- pr 514885`, copied the example code from https://d2lang.com/examples/elk/#example-terraform-resources, and produced this PNG.
https://github.com/user-attachments/assets/51da52cc-affb-4392-b5e6-69f12e133aa9
