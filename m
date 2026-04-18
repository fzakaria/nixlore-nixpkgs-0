From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-cpp-turboquant-amesianx: init at 1.6.0
Date: Sat, 18 Apr 2026 20:54:12 +0000
Message-ID: <510288.r4135062070@nixpkgs.nixlore.dev>
In-Reply-To: <510288@nixpkgs.nixlore.dev>
References: <510288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510288#pullrequestreview-4135062070
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apart from inline comments, commit series should be cleaned up - right now it includes 4 patches where 2 would do: first patch should add you as a new maintainer to the maintainers list; the second one should add the new package (in this order).

---

I'd like to understand a few things about the upstream project, perhaps you could clarify.

- Why was it not contributed to upstream `llama-cpp` project as a new backend / knob?
- What is the security maintenance policy for the forked project?
- Is the fork constantly rebased on latest `llama-cpp`?
- Is the fork supposed to be a drop-in replacement for `llama-cpp(-*)`?
- How popular is it? I see the project already has `flake.nix`, which is admirable. Are users not as well served by upstream Nix integration?
