From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betteralign: init at 0.8.3
Date: Wed, 07 Jan 2026 16:05:21 +0000
Message-ID: <469257.c3719596582@nixpkgs.nixlore.dev>
In-Reply-To: <469257@nixpkgs.nixlore.dev>
References: <469257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469257#issuecomment-3719596582
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be reproduced in nixpkgs-review. This probably implies that the program itself is not working properly, and is related to go's behavior difference in compilation. What you can do at this point is marking `broken = stdenv.hostPlatform.isAarch64;` in meta and submit an issue.
