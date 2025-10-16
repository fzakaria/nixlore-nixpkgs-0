From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Thu, 16 Oct 2025 22:41:48 +0000
Message-ID: <448889.c3413139884@nixpkgs.nixlore.dev>
In-Reply-To: <448889@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#issuecomment-3413139884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that we also want to turn of proxy_buffering in addition to proxy_request_buffering.

Otherwise, I implemented two small fixes for the things people found, and I think this is now rock solid to merge.
