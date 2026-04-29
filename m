From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Wed, 29 Apr 2026 22:16:41 +0000
Message-ID: <514498.c4347930332@nixpkgs.nixlore.dev>
In-Reply-To: <514498@nixpkgs.nixlore.dev>
References: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498#issuecomment-4347930332
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To better compare results it might be necessary we add information about the hardware the tests are run on.

I am not sure that the hardware has any impact on this either. I can reproduce this issue in both `x86_64-linux` and `aarch64-darwin`, both using fairly powerful machines (a AMD Ryzen 5 7600x with fast NVMe disks and 32GB of RAM for the Linux desktop, and a MacBook Pro M2 Pro for the macOS).
