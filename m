From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asmrepl: migrate to by-name and fix racc, upgrade
Date: Mon, 24 Nov 2025 14:26:16 +0000
Message-ID: <464594.r3500694190@nixpkgs.nixlore.dev>
In-Reply-To: <464594@nixpkgs.nixlore.dev>
References: <464594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464594#pullrequestreview-3500694190
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Copilot reviewed 3 out of 5 changed files in this pull request and generated no new comments.

Comments suppressed due to low confidence (1)
**pkgs/by-name/as/asmrepl/Gemfile:6**
* The `racc` and `rbs` gem declarations are outside the `source 'https://rubygems.org' do ... end` block. They should be moved inside the block (after line 2) to ensure they are sourced from rubygems.org. The correct structure should be:
```ruby
source 'https://rubygems.org' do
  gem 'asmrepl'
  gem "racc", "~> 1.8"
  gem "rbs", "~> 3.9"
end
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
