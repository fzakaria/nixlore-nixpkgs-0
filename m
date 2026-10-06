From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: add instructions for LLMs
Date: Tue, 06 Oct 2026 03:47:30 +0000
Message-ID: <570711.c6008926730@nixpkgs.nixlore.dev>
In-Reply-To: <570711@nixpkgs.nixlore.dev>
References: <570711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570711#issuecomment-6008926730
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this is a weak guardrail, it is better than no guardrail to curb LLM slop. It seems to help other big projects like QEMU, Node.js, Rust, and systemd

- https://github.com/qemu/qemu/blob/master/AGENTS.md
> Currently people may be inadvertently not following our documented
process for code submissions because people often don't read the docs.
However AI Agents do tend to try and follow instructions so lets help
them out.

(from initial commit description)

- https://github.com/nodejs/node/blob/main/AGENTS.md

https://github.com/nodejs/node/blame/3a4454151a5e551d2f4fb2f7518343f6e645a419/AGENTS.md#L9-L25

- https://github.com/rust-lang/rust/blob/main/AGENTS.md
> The goal here is to *reduce the amount of slop PRs*, not as a blanket endorsement of using agents to work on `rust-lang/rust`.

(from inital commit description)

- https://github.com/systemd/systemd/blob/main/AGENTS.md

> Let's add a canary so that we can distinguish AI written
code that was not looked at in any way or form by its author
easily in pull requests.

(from updated commit a month ago)
