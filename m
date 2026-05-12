From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Tue, 12 May 2026 05:05:51 +0000
Message-ID: <519226.r4268940238@nixpkgs.nixlore.dev>
In-Reply-To: <519226@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#pullrequestreview-4268940238
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on the source build!

As for the future of `losslesscut-bin`, I would keep it inside the upcoming release considering the release schedule. If the source build works on `x86_64-linux`, `aarch64-linux` and `aarch64-darwin`, I would deprecate and drop `losslesscut-bin`.
