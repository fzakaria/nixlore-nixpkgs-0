From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 24 Apr 2026 15:27:19 +0000
Message-ID: <506150.r4171620156@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4171620156
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000,

Thank you for your time reviewing my PR.
Ensuring its best quality is what I would love to do.

I have:
 
1. rearranged the attributes,
2. changed the way I pass packages to `targetPkgs` (see my comment in the thread https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3114471096)
3. **not yet** replaced `$src` with `.` because it broke the build (please also see my comments for details) 

The changes are organized into separate additional commits which I am happy to squash if approved.

Please let me know your thoughts on the current implementation.

P.S.

I'm very happy to improve the readability by preceding expecations about the structure of files. However, the strength of the statement about the right attribute placement genuinely reminded me of the [Quartet](https://ru-wikipedia-org.translate.goog/wiki/%D0%9A%D0%B2%D0%B0%D1%80%D1%82%D0%B5%D1%82_(%D0%B1%D0%B0%D1%81%D0%BD%D1%8F)?_x_tr_sl=ru&_x_tr_tl=en&_x_tr_hl=en-US&_x_tr_pto=wapp) fable. I just can't recall seeing this placement preference in the guildelines. Moreover, I would even consider placing `meta` among the top-most attributes in the file for several reasons if I were to design a user-friendly fixed placement of the attributes.

I also believe that a direct comment as opposed to https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3114475784 would've been more helpful. I assume that I guessed the suggestion right, but a comment like this could've left some other first-time contributor helpless.
