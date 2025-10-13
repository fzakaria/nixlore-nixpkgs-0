From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Mon, 13 Oct 2025 23:18:50 +0000
Message-ID: <450065.c3399372997@nixpkgs.nixlore.dev>
In-Reply-To: <450065@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#issuecomment-3399372997
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, currently that just comments out all `webkitgtk_4_0`, it doesn't replace them with `webkitgtk_4_1`

Thanks. Reworded.



> As you currently mark these packages as broken, they will not appear during normal ZHF workflows.

I decided to just mark them as broken myself since they were already marked as insecure and switching them to `webkitgtk_4_1` might lead to successful builds with runtime issues.
