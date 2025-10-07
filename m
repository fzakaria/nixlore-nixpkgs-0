From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Tue, 07 Oct 2025 12:11:00 +0000
Message-ID: <449186.c3376608343@nixpkgs.nixlore.dev>
In-Reply-To: <449186@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#issuecomment-3376608343
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't set it in `nginx`, static files served by `nginx` won't have the header.
