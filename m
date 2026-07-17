From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Fri, 17 Jul 2026 15:39:39 +0000
Message-ID: <534657.c5004920089@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-5004920089
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, here is where we must make our stand.

Please don't tell me how to pick my battles. I wasn't engaged enough in the Nix community yet for most of the things you mentioned, or my opinions have shifted since then. When the Anduril NixCon thing happened I was still in university and a fresh Nix user with very different opinions than I have now. Some of the events went past me when they were going down. 

Generalizing to "we" like you're doing is very disgenous as has been pointed out. You don't know why folks may not have spoken up before, you don't know why they are speaking up now. So don't lecture them (and me) on when we should or shouldn't be speaking up. I decided to speak up now, my reasons are my own and you don't get to judge them.

> I added that bullet point about unfree/proprietary software to illustrate that, while nixpkgs includes them, it's not necessarily an endorsement of those principles. In the same way that an agents.md is not necessarily an endorsement.

Putting `AGENTS.md` and `CLAUDE.md` into `.gitignore` is not endorsing them. Including either of those files in the root of the repo is.

Let me pose a question, why doesn't Claude read `AGENTS.md`? I think the answer is obvious, it's marketing. 

Let's try another one, why do Jetbrains IDEs use `.idea` and VSCode uses `.vscode` at the root of the repo? Once again, marketing.

Why do LLM agents use `AGENTS.md` in the root of the repo and nowhere else? Marketing.

The root directory of a repository is a scarce resource. There is literally only one in any repository, you can't get any more scarce than that. Including `AGENTS.md` signals that we are accomodating the use of LLMs and as such that we are endorsing it. If we didn't, there would be no `AGENTS.md` and LLM use would be comoletely banned. 

I will agree with both `CLAUDE.md` and `AGENTS.md` under two different scenarios:
1. Both of those files get to live in the `doc` directory where they belong. Then I don't even care that `CLAUDE.md` has to exist.
2. We add `.idea`, `.vscode`, `.dir-locals.el`, and whatever other file can people think of. Why should LLMs get special treatement? I have to either teach my Emacs to understand editorconfig or add a local checkout ignore for `.dir-locals.el`.
