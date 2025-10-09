From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipal: init at 3.4.0
Date: Thu, 09 Oct 2025 20:43:43 +0000
Message-ID: <450234.c3387434322@nixpkgs.nixlore.dev>
In-Reply-To: <450234@nixpkgs.nixlore.dev>
References: <450234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450234#issuecomment-3387434322
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450234`
Commit: [`949a4e80f7b4e8eb4214bfd74e4603d5b1e7bd95`](https://github.com/NixOS/nixpkgs/commit/949a4e80f7b4e8eb4214bfd74e4603d5b1e7bd95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/949a4e80f7b4e8eb4214bfd74e4603d5b1e7bd95..pull/450234/head))
Merge: [`d06dabcdcc3305ecd2c56011da93f9e569e8411a`](https://github.com/NixOS/nixpkgs/commit/d06dabcdcc3305ecd2c56011da93f9e569e8411a)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18388131641

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- pipal
- rubyPackages.levenshtein (rubyPackages_3_3.levenshtein)
- rubyPackages_3_1.levenshtein
- rubyPackages_3_2.levenshtein
- rubyPackages_3_4.levenshtein
- rubyPackages_3_5.levenshtein

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- pipal
- rubyPackages.levenshtein (rubyPackages_3_3.levenshtein)
- rubyPackages_3_1.levenshtein
- rubyPackages_3_2.levenshtein
- rubyPackages_3_4.levenshtein
- rubyPackages_3_5.levenshtein

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rubyPackages_3_1.levenshtein

  :white_check_mark: 5 packages built:

- pipal
- rubyPackages.levenshtein (rubyPackages_3_3.levenshtein)
- rubyPackages_3_2.levenshtein
- rubyPackages_3_4.levenshtein
- rubyPackages_3_5.levenshtein

---

Error logs: `x86_64-darwin`

rubyPackages_3_1.levenshtein
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
buildFlags:
ERROR:  Loading command: install (NameError)
	uninitialized constant Gem::Commands::InstallCommand

      Gem::Commands.const_get(const_name).new
                   ^^^^^^^^^^
Did you mean?  Gem::InstallUpdateOptions
	/nix/store/2hj73dvk6drqnwz6zwsivqjvgv5haygk-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:241:in `const_get&#x27;
	/nix/store/2hj73dvk6drqnwz6zwsivqjvgv5haygk-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:241:in `load_and_instantiate&#x27;
	/nix/store/2hj73dvk6drqnwz6zwsivqjvgv5haygk-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:138:in `[]&#x27;
	/nix/store/2hj73dvk6drqnwz6zwsivqjvgv5haygk-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:210:in `find_command&#x27;
	/nix/store/2hj73dvk6drqnwz6zwsivqjvgv5haygk-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:250:in `invoke_command&#x27;
	/nix/store/2hj73dvk6drqnwz6zwsivqjvgv5haygk-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:194:in `process_args&#x27;
	/nix/store/2hj73dvk6drqnwz6zwsivqjvgv5haygk-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:152:in `run&#x27;
	/nix/store/2hj73dvk6drqnwz6zwsivqjvgv5haygk-ruby-3.1.7/lib/ruby/3.1.0/rubygems/gem_runner.rb:57:in `run&#x27;
	/nix/store/2hj73dvk6drqnwz6zwsivqjvgv5haygk-ruby-3.1.7/bin/gem:21:in `&lt;main&gt;&#x27;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rubyPackages_3_1.levenshtein

  :white_check_mark: 5 packages built:

- pipal
- rubyPackages.levenshtein (rubyPackages_3_3.levenshtein)
- rubyPackages_3_2.levenshtein
- rubyPackages_3_4.levenshtein
- rubyPackages_3_5.levenshtein

---

Error logs: `aarch64-darwin`

rubyPackages_3_1.levenshtein
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
buildFlags:
ERROR:  Loading command: install (NameError)
	uninitialized constant Gem::Commands::InstallCommand

      Gem::Commands.const_get(const_name).new
                   ^^^^^^^^^^
Did you mean?  Gem::InstallUpdateOptions
	/nix/store/psh3gx37yq00ljcmjlbkvb0d0prsslng-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:241:in `const_get&#x27;
	/nix/store/psh3gx37yq00ljcmjlbkvb0d0prsslng-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:241:in `load_and_instantiate&#x27;
	/nix/store/psh3gx37yq00ljcmjlbkvb0d0prsslng-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:138:in `[]&#x27;
	/nix/store/psh3gx37yq00ljcmjlbkvb0d0prsslng-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:210:in `find_command&#x27;
	/nix/store/psh3gx37yq00ljcmjlbkvb0d0prsslng-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:250:in `invoke_command&#x27;
	/nix/store/psh3gx37yq00ljcmjlbkvb0d0prsslng-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:194:in `process_args&#x27;
	/nix/store/psh3gx37yq00ljcmjlbkvb0d0prsslng-ruby-3.1.7/lib/ruby/3.1.0/rubygems/command_manager.rb:152:in `run&#x27;
	/nix/store/psh3gx37yq00ljcmjlbkvb0d0prsslng-ruby-3.1.7/lib/ruby/3.1.0/rubygems/gem_runner.rb:57:in `run&#x27;
	/nix/store/psh3gx37yq00ljcmjlbkvb0d0prsslng-ruby-3.1.7/bin/gem:21:in `&lt;main&gt;&#x27;</pre>
