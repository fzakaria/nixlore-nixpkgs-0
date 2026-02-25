From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove wlroots_0_17 (tracking issue)
Date: Wed, 25 Feb 2026 15:26:16 +0000
Message-ID: <487843.c3960073577@nixpkgs.nixlore.dev>
In-Reply-To: <487843@nixpkgs.nixlore.dev>
References: <487843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487843#issuecomment-3960073577
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coincidentally, I was looking at this without having realized someone opened an issue. The current version of gamescope in NixOS *already* uses `wlroots-0.18`, the NixOS derivation is "wrong", it just doesn't happen to really matter because gamescope is using a vendored copy and the derivation only uses the wlroots attribute for the build inputs. We can already update it to 0.18 in the derivation with no impact. #494068

---

#494068 was merged (wow, quick review, I didn't even finish my nixpkgs-review run before it was done merging 😅) so that can be crossed off the list.

The pixman PR was also merged, I can see. So that just leaves pywlroots and waybox.

I agree with removing pywlroots: it was added for qtile in #141866 and doesn't appear to be used by anything now that qtile is no longer depending on it. #494077  (update: That was just merged too. Very expedient reviews/merges.)

So that just leaves waybox.

edit: P.S.: Sorry for probably causing a bunch of notifications during Chinese New Years celebrations. I didn't really think about that until just now.
