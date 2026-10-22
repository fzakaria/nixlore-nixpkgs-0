From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/esphome: add stateDir option
Date: Thu, 22 Oct 2026 16:28:03 +0000
Message-ID: <562404.c6345816396@nixpkgs.nixlore.dev>
In-Reply-To: <562404@nixpkgs.nixlore.dev>
References: <562404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562404#issuecomment-6345816396
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the benefit of this? Seems to only add complexity to the module. If a user really wants a different location (e.g. to store on a different disk) a bind mount in the system should achieve the same thing, right?
