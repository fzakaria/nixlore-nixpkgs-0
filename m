From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add default-enabled waylandSupport to the wrapper
Date: Tue, 02 Sep 2025 10:03:33 +0000
Message-ID: <439451.c3244658435@nixpkgs.nixlore.dev>
In-Reply-To: <439451@nixpkgs.nixlore.dev>
References: <439451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439451#issuecomment-3244658435
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace `true` with `stdenv.hostPlatform.isLinux` then?
