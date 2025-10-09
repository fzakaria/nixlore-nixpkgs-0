From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Thu, 09 Oct 2025 14:05:36 +0000
Message-ID: <449266.c3386039149@nixpkgs.nixlore.dev>
In-Reply-To: <449266@nixpkgs.nixlore.dev>
References: <449266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449266#issuecomment-3386039149
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

suspect it was due to `prompt-toolkit` bump https://github.com/NixOS/nixpkgs/pull/443601
upstream still uses 3.0.51
will try pinning that
