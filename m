From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.enlightenment: add option to exclude packages
Date: Thu, 14 Aug 2025 15:19:38 +0000
Message-ID: <433631.r3121015186@nixpkgs.nixlore.dev>
In-Reply-To: <433631@nixpkgs.nixlore.dev>
References: <433631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433631#pullrequestreview-3121015186
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

VM starts for me on ce3007ed6032fdb64d6cc1d0e88f43d74c542638 with `environment.enlightenment.excludePackages = [ pkgs.enlightenment.econnman ];`.

> This allows for instance to exclude econnman, which currently does not build with python 3.13.

Well if econnman does not build I guess you might want to stop shipping it  in the module by default... 🤷

https://github.com/user-attachments/assets/6259b2a2-e6c8-49bf-a180-965837b5109a

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
