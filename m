From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages: pin mini_magick to 5.2.0
Date: Mon, 24 Nov 2025 20:54:00 +0000
Message-ID: <464673.c3572686026@nixpkgs.nixlore.dev>
In-Reply-To: <464673@nixpkgs.nixlore.dev>
References: <464673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464673#issuecomment-3572686026
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified:

```
❯ nix flake update --override-input nixpkgs github:kirillrdy/nixpkgs/ruby-packages && nix run .#build -- "./public"
warning: updating lock file "/home/victor/my projects/engmark.gitlab.io/flake.lock":
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/8346ff632e3a7b25f3e5a7dd98b72755eae3bb0f?narHash=sha256-ux/SC0RlJ0WT04LCZzHq7obWSwUXt0JXaVzA7a/pN2A%3D' (2025-11-15)
  → 'github:kirillrdy/nixpkgs/33b53302d324b4f736d54786f4e543575c7cf198?narHash=sha256-7KnXgrHHr1fp6sD8Vp3N%2BrDgaLq6axlykSJdMUoiohA%3D' (2025-11-24)
warning: Git tree '/home/victor/my projects/engmark.gitlab.io' is dirty
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Configuration file: /home/victor/my projects/engmark.gitlab.io/_config.yml
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
            Source: /home/victor/my projects/engmark.gitlab.io
       Destination: ./public
 Incremental build: disabled. Enable with --incremental
      Generating... 
WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

[jekyll-webmention_io] Beginning to gather webmentions of your posts. This may take a while. 
[jekyll-webmention_io] Lookups have been cached. 
[jekyll-webmention_io] Incoming webmentions have been cached. 
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
[jekyll-webmention_io] Collecting webmentions you’ve made. This may take a while. 
[jekyll-webmention_io] Encountered unexpected malformed URI '//g;p' in /home/victor/my projects/engmark.gitlab.io/_posts/2008-03-18-howto-copying-vcard-address-books-to-nokia-6300-via-bluetooth-on-ubuntu-linux.html, skipping... 
[jekyll-webmention_io] Encountered unexpected malformed URI '//+' in /home/victor/my projects/engmark.gitlab.io/_posts/2009-10-02-graphviz-dot-mode-for-emacs-patch.html, skipping... 
[jekyll-webmention_io] Encountered unexpected malformed URI '//*' in /home/victor/my projects/engmark.gitlab.io/_posts/2010-04-20-howto-timelapse-video-from-photos.html, skipping... 
[jekyll-webmention_io] Encountered unexpected malformed URI '//$' in /home/victor/my projects/engmark.gitlab.io/_posts/2010-07-26-cvs2git2svn.html, skipping... 
[jekyll-webmention_io] Encountered unexpected malformed URI '//$' in /home/victor/my projects/engmark.gitlab.io/_posts/2010-07-26-cvs2git2svn.html, skipping... 
[jekyll-webmention_io] Encountered unexpected malformed URI 'http://127.0.0.1:$' in /home/victor/my projects/engmark.gitlab.io/_posts/2024-12-01-tls-certificate-setup-on-nixos.md, skipping... 
[jekyll-webmention_io] Encountered unexpected malformed URI '//;' in /home/victor/my projects/engmark.gitlab.io/_posts/2024-12-01-tls-certificate-setup-on-nixos.md, skipping... 
[jekyll-webmention_io] Encountered unexpected malformed URI '//alice@big`,' in /home/victor/my projects/engmark.gitlab.io/_posts/2025-08-09-remote-nix-build-footguns.md, skipping... 
[jekyll-webmention_io] Outgoing webmentions have been cached. 
       Jekyll Feed: Generating feed for posts
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
/nix/store/ls4vz04kw320s2cwkdnkk9ckl34kdwfm-ruby3.3-jekyll-favicon-0.2.9/lib/ruby/gems/3.3.0/gems/jekyll-favicon-0.2.9/lib/jekyll/favicon/tag.rb:17: warning: Passing safe_level with the 2nd argument of ERB.new is deprecated. Do not use it, and specify other arguments as keyword arguments.
/nix/store/ls4vz04kw320s2cwkdnkk9ckl34kdwfm-ruby3.3-jekyll-favicon-0.2.9/lib/ruby/gems/3.3.0/gems/jekyll-favicon-0.2.9/lib/jekyll/favicon/tag.rb:17: warning: Passing trim_mode with the 3rd argument of ERB.new is deprecated. Use keyword argument like ERB.new(str, trim_mode: ...) instead.
/nix/store/ls4vz04kw320s2cwkdnkk9ckl34kdwfm-ruby3.3-jekyll-favicon-0.2.9/lib/ruby/gems/3.3.0/gems/jekyll-favicon-0.2.9/lib/jekyll/favicon/tag.rb:17: warning: Passing safe_level with the 2nd argument of ERB.new is deprecated. Do not use it, and specify other arguments as keyword arguments.
/nix/store/ls4vz04kw320s2cwkdnkk9ckl34kdwfm-ruby3.3-jekyll-favicon-0.2.9/lib/ruby/gems/3.3.0/gems/jekyll-favicon-0.2.9/lib/jekyll/favicon/tag.rb:17: warning: Passing trim_mode with the 3rd argument of ERB.new is deprecated. Use keyword argument like ERB.new(str, trim_mode: ...) instead.
[omitted many thousands of lines of warnings like the above]
                    done in 149.321 seconds.
 Auto-regeneration: disabled. Use --watch to enable.
```

So it's kinda working, but with a _lot_ of new warnings.
