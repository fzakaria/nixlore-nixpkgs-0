From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: mark as working on kernel 7.1
Date: Mon, 15 Jun 2026 08:00:42 +0000
Message-ID: <531909.c4705785210@nixpkgs.nixlore.dev>
In-Reply-To: <531909@nixpkgs.nixlore.dev>
References: <531909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531909#issuecomment-4705785210
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainers: @davidak @johnrtitor

It's a frequent annoyance that we ship the ISO also with the latest kernel by default, and bcachefs tends to block eval (blocking everything) when a new kernel comes out.
