From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [26.05] matrix-continuwuity: mark as insecure, matrix-continuwuity_latest: init at 26.9.1
Date: Mon, 28 Sep 2026 08:10:35 +0000
Message-ID: <567772.c5866017132@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772#issuecomment-5866017132
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked all missed commits and search-and-replaced the patches to `matrix-continuwuity_latest`, as discussed in #567722. Tried to have a sensible history here. A downside of this approach is that if a critical security issue were to occur, backporting using a label does not work, so let me know what you think! @diogotcorreia @adamcstephens @Henry-Hiles
