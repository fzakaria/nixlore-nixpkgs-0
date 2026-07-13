From: "maximsmol" <maximsmol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waterfox-bin: init at 6.6.16.1
Date: Mon, 13 Jul 2026 16:46:28 +0000
Message-ID: <541154.c4960381756@nixpkgs.nixlore.dev>
In-Reply-To: <541154@nixpkgs.nixlore.dev>
References: <541154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541154#issuecomment-4960381756
X-GitHub-Login: maximsmol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, given the source build policy, happy to close this once #475318 lands.

Not sure on the simplicity claim tho, fetching pre-built binaries is definitely simpler than building from source. The other PR depends on the Firefox builder, which is itself quite massive. Change count is also very similar and mostly inflated here by my verbose Python update script.
