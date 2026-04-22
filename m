From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fish-scripting: init at 0-unstable-2024-09-19
Date: Wed, 22 Apr 2026 19:16:51 +0000
Message-ID: <512482.r4157235227@nixpkgs.nixlore.dev>
In-Reply-To: <512482@nixpkgs.nixlore.dev>
References: <512482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512482#pullrequestreview-4157235227
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks for your first contribution to nixpkgs! I don't know if this plugin is particularly useful though, since this can be boiled down to adding the following to `config.fish`:

```
abbr .. 'cd ..'
abbr ... 'cd ../..'
abbr .... 'cd ../../..'
abbr .4 'cd ../../..'
abbr ..... 'cd ../../../..'
abbr .5 'cd ../../../..'
abbr / 'cd /'
abbr ~ 'cd ~'
abbr - 'cd -'
abbr ll 'ls -lhA'
abbr l. 'ls -a'
abbr md 'mkdir -p'
abbr rd 'rmdir'
abbr mkdir 'mkdir -p'
abbr rm 'rm -r'
abbr rmrf 'rm -rf'
abbr cp 'cp -r'
abbr ln 'ln -s'
```

... which is just very opinionated and not interesting enough that it needs to be a reusable component...

(feel free to disagree, I don't mean to talk down on you or something)

Still don't feel discouraged by this, I suggest (though these are a thing of the past, but still a nice list to look through) looking through either [packaging requests](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20label%3A%220.kind%3A%20packaging%20request%22%20-reason%3Acompleted), or [repology trending packages](https://repology.org/tools/trending) (and repology generally) to find projects to package and maintain in nixpkgs.
