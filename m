From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: relax zxing-cpp dependency constraint
Date: Sun, 02 Aug 2026 10:40:28 +0000
Message-ID: <548268.c5157255095@nixpkgs.nixlore.dev>
In-Reply-To: <548268@nixpkgs.nixlore.dev>
References: <548268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548268#issuecomment-5157255095
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* fixes https://hydra.nixos.org/build/340117775
* https://github.com/zxing-cpp/zxing-cpp/releases#release-v3.0.0 discusses mainly additions and minor breaking changes
* https://github.com/zxing-cpp/zxing-cpp/releases#release-v3.1.0 is only additions
* it seems the bump upstream was pretty unceremonious https://github.com/dynobo/normcap/commit/e2857205aaba8c169161d695b7ffb4ba1174fe4f

should be safe, diff LGTM
