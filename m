From: "Ra77a3l3-jar" <Ra77a3l3-jar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steelix: add patch for correct grammar extensions on darwin
Date: Tue, 02 Jun 2026 17:19:36 +0000
Message-ID: <527139.c4605042564@nixpkgs.nixlore.dev>
In-Reply-To: <527139@nixpkgs.nixlore.dev>
References: <527139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527139#issuecomment-4605042564
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the contribution.

At the moment there is also #524953 open, which fixes #523527 by correctly packaging the Steelix runtime. Currently the grammars, themes, and queries are not being packaged, so syntax highlighting and themes are not working for users.

From what i understood your fix assumes that the runtime and grammars are packaged and found correctly. Because of that i think #524953 should be merged first. Let me know if you think this order in the merge is not necesery.
