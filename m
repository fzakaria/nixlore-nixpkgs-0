From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencher, bencher-console: init at 0.5.8
Date: Thu, 30 Oct 2025 07:12:43 +0000
Message-ID: <456672.c3466402370@nixpkgs.nixlore.dev>
In-Reply-To: <456672@nixpkgs.nixlore.dev>
References: <456672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456672#issuecomment-3466402370
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could move the non-cli binaries to their own outputs, meaning that we compile everything at once but parts can be selectively downloaded.
