From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Thu, 31 Jul 2025 16:59:38 +0000
Message-ID: <429835.c3140699372@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#issuecomment-3140699372
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like aarch64 darwin builds are failing due to narwhals segfaulting in the tests

https://github.com/user-attachments/assets/95bf2edd-34ec-4de8-94e8-5971cae9fe60

Added local networking for the x86_64 darwin build which is progressing
