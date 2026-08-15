From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Gccng misc fixes
Date: Sat, 15 Aug 2026 00:24:44 +0000
Message-ID: <551313.c5299478513@nixpkgs.nixlore.dev>
In-Reply-To: <551313@nixpkgs.nixlore.dev>
References: <551313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551313#issuecomment-5299478513
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I could decide on this being an abuse of the commit bit. I did however did at least get to look at this PR a bit before it was merged and nothing screamed weird to me but I didn't have the time for a larger review. As someone who's been involved in the GCC NG work, GCC NG is not by anything in Nixpkgs and there's no guarantee that GCC NG is production worthy. The use of LLM's to help with GCC NG actually is nice if you can get it to systematically debug build failures (ie Claude Code with the superpowers plugin + skills). It definitely makes debugging weird build failures much easier. With how monolithic GCC is and the overall goal of GCC NG to make it less monolithic, it is certainly useful to help break down what's missing, what's not configured right, etc.

AI usage in itself isn't bad if it's done by someone who knows what they're doing and I trust John knows what he's doing. Anyway, not going to elaborate any further and I think this would be better for someone from a team responsible for the commit bit stuff to chime in on whether this is allowed or not.
