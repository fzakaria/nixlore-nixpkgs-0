From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam missing Library: Persists through NixOS re-installation.
Date: Thu, 30 Apr 2026 15:31:48 +0000
Message-ID: <514891.c4353833228@nixpkgs.nixlore.dev>
In-Reply-To: <514891@nixpkgs.nixlore.dev>
References: <514891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514891#issuecomment-4353833228
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would start by running `nix-store --verify --repair --check-contents`.
