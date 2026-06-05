From: "benjajaja" <benjajaja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdfried: 0.15.0 -> 0.22.0
Date: Fri, 05 Jun 2026 16:02:10 +0000
Message-ID: <527560.c4633327057@nixpkgs.nixlore.dev>
In-Reply-To: <527560@nixpkgs.nixlore.dev>
References: <527560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527560#issuecomment-4633327057
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman it might not be flaky, I had to suppress those failing tests on macos because they are snapshots of some ASCII-art that seem to vary across archs, due to the ASCII-art library (chafa) behaving slightly different across archs. I will just suppress them on aarch64 too.
