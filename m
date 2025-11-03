From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight-gui: fix build with CMake 4.0
Date: Mon, 03 Nov 2025 08:31:58 +0000
Message-ID: <456739.c3479406073@nixpkgs.nixlore.dev>
In-Reply-To: <456739@nixpkgs.nixlore.dev>
References: <456739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456739#issuecomment-3479406073
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't changed in years and also fails to build; it's a cmake compatibility issue for which the most obvious fix was to set that environment variable.
