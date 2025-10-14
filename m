From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-repair: 0.51.0 -> 0.52.0; json-repair: init at 0.52.0
Date: Tue, 14 Oct 2025 16:01:44 +0000
Message-ID: <451895.c3402605678@nixpkgs.nixlore.dev>
In-Reply-To: <451895@nixpkgs.nixlore.dev>
References: <451895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451895#issuecomment-3402605678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That makes sense. This tool is designed to guess at how broken JSON is supposed to look. CrewAI is specifically testing for a specific result out of this package.
> 
> Upstream the CrewAI project has pinned their dependency to [version 0.25.2 of json-repair](https://github.com/crewAIInc/crewAI/blob/bf2e2a42da0b0563064fcf5d3eafdea50483483f/pyproject.toml#L35) so it's honestly surprising it hasn't broken long before this.
> 
> Should this be considered a bug for json-repair or for crewai? I could update this PR to also suppress those failing downstream tests, but I don't know that product to verify if it's breaking anything.

Ok, thanks for the heads up.
I think that the most logical course of action would be to submit an issue on the `crewai` repo and see what they tell us.
