From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirt-guests: remove unexpected service dependency on libvirtd.service
Date: Sat, 31 Jan 2026 13:50:57 +0000
Message-ID: <485146.c3828566187@nixpkgs.nixlore.dev>
In-Reply-To: <485146@nixpkgs.nixlore.dev>
References: <485146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485146#issuecomment-3828566187
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested that the scenario described in the commit message of https://github.com/NixOS/nixpkgs/commit/cb4d104bafe40d21ac1d59b0f3c5c39bc9ef04ef still works after this change? IOW, does this still stop VMs cleanly on shutdown?
