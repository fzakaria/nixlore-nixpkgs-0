From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: fix build
Date: Sat, 30 Aug 2025 15:00:47 +0000
Message-ID: <437042.c3239323398@nixpkgs.nixlore.dev>
In-Reply-To: <437042@nixpkgs.nixlore.dev>
References: <437042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437042#issuecomment-3239323398
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looking at the error... it should be a simple fix. Just add `writableTmpDirAsHomeHook` to the nativeBuildInputs for darwin.

https://github.com/user-attachments/assets/9e9d83f5-38a8-42f5-80d8-3089a87dbefe
