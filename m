From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: converge arguments that determines `useFetchGit`
Date: Tue, 28 Oct 2025 15:57:03 +0000
Message-ID: <456226.r3389509824@nixpkgs.nixlore.dev>
In-Reply-To: <456226@nixpkgs.nixlore.dev>
References: <456226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456226#pullrequestreview-3389509824
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the performance results, this is a 1% time regression due to the additional complexity in this extremely hot code path.

Is there a way to shave that down without losing the correctness gains?
