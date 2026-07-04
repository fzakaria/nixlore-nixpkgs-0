From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-unwrapped: init at 1.19.4
Date: Sat, 04 Jul 2026 19:17:52 +0000
Message-ID: <510892.c4883532995@nixpkgs.nixlore.dev>
In-Reply-To: <510892@nixpkgs.nixlore.dev>
References: <510892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510892#issuecomment-4883532995
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im not sure sable supports macOS like cinny does. If you are sure it's not supported you can mark darwin as broken for now `broken = stdenv.hostPlatform.isDarwin;`
