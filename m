From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libunity: drop
Date: Mon, 05 Oct 2026 06:21:12 +0000
Message-ID: <570175.c5989205848@nixpkgs.nixlore.dev>
In-Reply-To: <570175@nixpkgs.nixlore.dev>
References: <570175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570175#issuecomment-5989205848
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. In this  case, I meant the electron link and also the following, where the PR summary is more accurate:

```diff
-grsync: drop libunity dependency and related no longer required build inputs
+grsync: remove libunity from buildInputs
```

IMO it is also nice to include speculation in the commit message that lead to the commit being needed if we have no other info, as long as properly marked as such. Otherwise, it is not clear from the commit message **why** the change was made, which is IMO the most important feature, when looking at the history.

> whether the Electron 44 change is the underlying cause, since I could only find some vague references to the connection between Electron and libunity.

Searching for PRs mentioning libunity on the upstream repo:

- The removal PR: https://github.com/electron/electron/pull/51649
- The reintroduction of the feature without any extra dependencies: https://github.com/electron/electron/pull/52739
- Backported to 44: https://github.com/electron/electron/pull/52895
- Not backported to 43: https://github.com/electron/electron/pull/52948

So, yeah, the Arch wiki is outdated.

> Sorry for the rather verbose answer, just wanted to clarify what my thought process was.

No problem, glad to read that and to explain my POV.
