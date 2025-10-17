From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: how to handle 'external' dependencies?
Date: Fri, 17 Oct 2025 17:53:35 +0000
Message-ID: <452721.c3416530183@nixpkgs.nixlore.dev>
In-Reply-To: <452721@nixpkgs.nixlore.dev>
References: <452721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452721#issuecomment-3416530183
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `propagatedBuildInputs` is a good way to force deps to be present in the environment IMO.

Quite the opposite. It causes every transitive reverse dependency to have the package in its build inputs.
