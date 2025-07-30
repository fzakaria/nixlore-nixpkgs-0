From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 14:32:31 +0000
Message-ID: <429553.c3136626828@nixpkgs.nixlore.dev>
In-Reply-To: <429553@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#issuecomment-3136626828
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just recently adopted audit 

Very cool! Glad that someone is taking care of it.

I mostly care about being able to disable this to not rely on bash (i.e. this commit: 19d79d2b918969c4832276a5969464e01fb2e105) as part of the [Bashless Activation](https://github.com/NixOS/nixpkgs/issues/428908) initiative.

Although I think all the changes make a lot of sense and are easy wins, I'd be willing to reduce the scope of this PR to only 19d79d2b918969c4832276a5969464e01fb2e105 if that helps you.
