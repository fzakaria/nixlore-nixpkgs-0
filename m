From: "Daniil-Makarov" <Daniil-Makarov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: fix static backgrounds falling back to GStreamer
Date: Thu, 03 Sep 2026 09:38:26 +0000
Message-ID: <557063.c5523723480@nixpkgs.nixlore.dev>
In-Reply-To: <557063@nixpkgs.nixlore.dev>
References: <557063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557063#issuecomment-5523723480
X-GitHub-Login: Daniil-Makarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed after your approval — apologies for the churn. The diff is functionally the same three wrapper pieces; what changed is:

* the commit now carries the `Assisted-by:` trailer required by the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy), plus a body explaining the why;
* the two comments in `package.nix` are shortened to match the style of the surrounding file;
* the description now uses the template checklist and carries the disclosure.

I should have read `CONTRIBUTING.md` before opening this rather than after. Please re-approve when convenient.

Disclosure: this comment was written with LLM assistance (Claude Code, `claude-opus-5`), reviewed by me.
