From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb-run: enable darwin support
Date: Wed, 06 May 2026 10:56:12 +0000
Message-ID: <517264.c4387294455@nixpkgs.nixlore.dev>
In-Reply-To: <517264@nixpkgs.nixlore.dev>
References: <517264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517264#issuecomment-4387294455
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517264`
Commit: `6d8283204ed34023c45c702e70ad3862d8488561`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- perlPackages.Gtk3ImageView (perl5Packages.Gtk3ImageView)
- perlPackages.Gtk3ImageView.devdoc (perl5Packages.Gtk3ImageView.devdoc)
- quodlibet
- quodlibet-without-gst-plugins
- quodlibet-without-gst-plugins.dist
- quodlibet-without-gst-plugins.doc
- quodlibet.dist
- quodlibet.doc

  :white_check_mark: 20 packages built:

- drawio-headless
- eyewitness
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- python313Packages.dogtail
- python313Packages.dogtail.dev
- python313Packages.dogtail.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- xdot (python313Packages.xdot)
- xdot.dist (python313Packages.xdot.dist)
- python314Packages.dogtail
- python314Packages.dogtail.dev
- python314Packages.dogtail.dist
- python314Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter.dist
- python314Packages.xdot
- python314Packages.xdot.dist
- tg-timer
- xvfb-run

---

Error logs: `aarch64-darwin`

perlPackages.Gtk3ImageView
<pre>t/91_critic.t .......... skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.

Test Summary Report
-------------------
t/2_transparent.t    (Wstat: 512 (exited 2) Tests: 1 Failed: 0)
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 4 tests but ran 1.
t/3_zoom.t           (Wstat: 65280 (exited 255) Tests: 1 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 7 tests but ran 1.
t/4_select.t         (Wstat: 65280 (exited 255) Tests: 1 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 2 tests but ran 1.
t/5_filter.t         (Wstat: 512 (exited 2) Tests: 1 Failed: 0)
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 10 tests but ran 1.
Files=7, Tests=43,  1 wallclock secs ( 0.01 usr  0.01 sys +  0.60 cusr  0.26 csys =  0.88 CPU)
Result: FAIL
Failed 4/7 test programs. 0/43 subtests failed.
make: *** [Makefile:910: test_dynamic] Error 255</pre>

quodlibet
<pre>gzipping man pages under /nix/store/2pbyqqgaiwyb3v9s4415rklhflxqmwmx-quodlibet-4.7.1/share/man/
patching script interpreter paths in /nix/store/2pbyqqgaiwyb3v9s4415rklhflxqmwmx-quodlibet-4.7.1
stripping (with command strip and flags -S) in  /nix/store/2pbyqqgaiwyb3v9s4415rklhflxqmwmx-quodlibet-4.7.1/lib /nix/store/2pbyqqgaiwyb3v9s4415rklhflxqmwmx-quodlibet-4.7.1/bin
checking for references to /nix/var/nix/builds/nix-83367-3653156908/ in /nix/store/jkhm6djz268nqr28jai24jsqcv1s90ps-quodlibet-4.7.1-doc...
patching script interpreter paths in /nix/store/jkhm6djz268nqr28jai24jsqcv1s90ps-quodlibet-4.7.1-doc
checking for references to /nix/var/nix/builds/nix-83367-3653156908/ in /nix/store/44xcwnp1gx4gz6s0n6k4zqn68ga44m0b-quodlibet-4.7.1-dist...
patching script interpreter paths in /nix/store/44xcwnp1gx4gz6s0n6k4zqn68ga44m0b-quodlibet-4.7.1-dist
Rewriting #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 to #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12
wrapping `/nix/store/2pbyqqgaiwyb3v9s4415rklhflxqmwmx-quodlibet-4.7.1/bin/.operon-wrapped&#x27;...
Rewriting #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 to #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12
wrapping `/nix/store/2pbyqqgaiwyb3v9s4415rklhflxqmwmx-quodlibet-4.7.1/bin/.quodlibet-wrapped&#x27;...
Rewriting #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 to #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12
wrapping `/nix/store/2pbyqqgaiwyb3v9s4415rklhflxqmwmx-quodlibet-4.7.1/bin/.exfalso-wrapped&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
dbus-daemon[87744]: Failed to start message bus: launchd&#x27;s environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.

dbus-run-session: EOF reading address from bus daemon</pre>

quodlibet-without-gst-plugins
<pre>patching script interpreter paths in /nix/store/r603p9xhhzmmd9nyci42b8a0iyxylp2a-quodlibet-without-gst-plugins-4.7.1
stripping (with command strip and flags -S) in  /nix/store/r603p9xhhzmmd9nyci42b8a0iyxylp2a-quodlibet-without-gst-plugins-4.7.1/lib /nix/store/r603p9xhhzmmd9nyci42b8a0iyxylp2a-quodlibet-without-gst-plugins-4.7.1/bin
checking for references to /nix/var/nix/builds/nix-83367-3653156909/ in /nix/store/ilrxr6wn3v4am03w9bq5h1wk5mw51pgb-quodlibet-without-gst-plugins-4.7.1-doc...
patching script interpreter paths in /nix/store/ilrxr6wn3v4am03w9bq5h1wk5mw51pgb-quodlibet-without-gst-plugins-4.7.1-doc
checking for references to /nix/var/nix/builds/nix-83367-3653156909/ in /nix/store/9bqkaql89kz7cpc8cpdvmcvgi4wf1jfw-quodlibet-without-gst-plugins-4.7.1-dist...
patching script interpreter paths in /nix/store/9bqkaql89kz7cpc8cpdvmcvgi4wf1jfw-quodlibet-without-gst-plugins-4.7.1-dist
Rewriting #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 to #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12
wrapping `/nix/store/r603p9xhhzmmd9nyci42b8a0iyxylp2a-quodlibet-without-gst-plugins-4.7.1/bin/.operon-wrapped&#x27;...
Rewriting #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 to #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12
wrapping `/nix/store/r603p9xhhzmmd9nyci42b8a0iyxylp2a-quodlibet-without-gst-plugins-4.7.1/bin/.quodlibet-wrapped&#x27;...
Rewriting #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 to #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12
wrapping `/nix/store/r603p9xhhzmmd9nyci42b8a0iyxylp2a-quodlibet-without-gst-plugins-4.7.1/bin/.exfalso-wrapped&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
dbus-daemon[87745]: Failed to start message bus: launchd&#x27;s environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.

dbus-run-session: EOF reading address from bus daemon
/nix/store/v96njc45ry7jz64a4dbs9zk7xpxrib3r-xvfb-run-1+g87f6705/bin/.xvfb-run-wrapped: line 186: kill: (87736) - No such process</pre>
