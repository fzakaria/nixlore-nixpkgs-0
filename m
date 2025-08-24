From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make ext4 images with more free inodes
Date: Sun, 24 Aug 2025 09:25:14 +0000
Message-ID: <435770.r3149257606@nixpkgs.nixlore.dev>
In-Reply-To: <435770@nixpkgs.nixlore.dev>
References: <435770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435770#pullrequestreview-3149257606
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a big fan of setting a ratio and *hoping* it's good enough. Would it maybe be better to count the number of inodes we would need, inflate it by 10-20%, and set it manually with `-N`?
