From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: 0.5.10 -> 0.6.0
Date: Mon, 08 Dec 2025 22:29:22 +0000
Message-ID: <469003.c3629273600@nixpkgs.nixlore.dev>
In-Reply-To: <469003@nixpkgs.nixlore.dev>
References: <469003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469003#issuecomment-3629273600
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- 67d83e67b6e6b9148f21ff36d4b599a2afa63668 notes the deprecation of the two compile time variables to set the config path, which is now conjoined into a single main config path. A package argument option should be added for this since it's unlikely for this interface to change now.
