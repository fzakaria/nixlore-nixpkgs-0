From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: Add versionCheckHook
Date: Fri, 28 Nov 2025 16:18:20 +0000
Message-ID: <464619.c3589845177@nixpkgs.nixlore.dev>
In-Reply-To: <464619@nixpkgs.nixlore.dev>
References: <464619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464619#issuecomment-3589845177
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464619`
Commit: [`b79b3a33d6e6c2da12d422672f64caa78548bbd6`](https://github.com/NixOS/nixpkgs/commit/b79b3a33d6e6c2da12d422672f64caa78548bbd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b79b3a33d6e6c2da12d422672f64caa78548bbd6..pull/464619/head))
Merge: [`41c4b5446db8870e08294983e9a9abf67a4c456b`](https://github.com/NixOS/nixpkgs/commit/41c4b5446db8870e08294983e9a9abf67a4c456b)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19768542543

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- alacritty-graphics
- alacritty-graphics.terminfo

  :white_check_mark: 3 packages built:

- alacritty
- alacritty.terminfo
- wio

---

Error logs: `x86_64-linux`

alacritty-graphics
<pre>      --daemon
          Do not spawn an initial window
      --working-directory &lt;WORKING_DIRECTORY&gt;
          Start the shell in the specified working directory
      --hold
          Remain open after child process exit
  -e, --command &lt;COMMAND&gt;...
          Command and args to execute (must be last argument)
  -T, --title &lt;TITLE&gt;
          Defines the window title [default: Alacritty]
      --class &lt;general&gt; | &lt;general&gt;,&lt;instance&gt;
          Defines window class/app_id on X11/Wayland [default: Alacritty]
  -o, --option &lt;OPTION&gt;...
          Override configuration file options [example: &#x27;cursor.style=&quot;Beam&quot;&#x27;]
  -h, --help
          Print help
  -V, --version
          Print version
Did not find version 0.16.1-graphics in the output of the command /nix/store/6clpfgj80qjs886rgdr16vxs7vrvz6pw-alacritty-0.16.1-graphics/bin/alacritty --version
alacritty 0.16.1</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- alacritty-graphics
- alacritty-graphics.terminfo

  :white_check_mark: 3 packages built:

- alacritty
- alacritty.terminfo
- wio

---

Error logs: `aarch64-linux`

alacritty-graphics
<pre>      --daemon
          Do not spawn an initial window
      --working-directory &lt;WORKING_DIRECTORY&gt;
          Start the shell in the specified working directory
      --hold
          Remain open after child process exit
  -e, --command &lt;COMMAND&gt;...
          Command and args to execute (must be last argument)
  -T, --title &lt;TITLE&gt;
          Defines the window title [default: Alacritty]
      --class &lt;general&gt; | &lt;general&gt;,&lt;instance&gt;
          Defines window class/app_id on X11/Wayland [default: Alacritty]
  -o, --option &lt;OPTION&gt;...
          Override configuration file options [example: &#x27;cursor.style=&quot;Beam&quot;&#x27;]
  -h, --help
          Print help
  -V, --version
          Print version
Did not find version 0.16.1-graphics in the output of the command /nix/store/9xrmrcy7gkl3nzkis3yrzkjvmymc8vhl-alacritty-0.16.1-graphics/bin/alacritty --version
alacritty 0.16.1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- alacritty-graphics
- alacritty-graphics.terminfo

  :white_check_mark: 2 packages built:

- alacritty
- alacritty.terminfo

---

Error logs: `x86_64-darwin`

alacritty-graphics
<pre>      --daemon
          Do not spawn an initial window
      --working-directory &lt;WORKING_DIRECTORY&gt;
          Start the shell in the specified working directory
      --hold
          Remain open after child process exit
  -e, --command &lt;COMMAND&gt;...
          Command and args to execute (must be last argument)
  -T, --title &lt;TITLE&gt;
          Defines the window title [default: Alacritty]
      --class &lt;general&gt; | &lt;general&gt;,&lt;instance&gt;
          Defines window class/app_id on X11/Wayland [default: Alacritty]
  -o, --option &lt;OPTION&gt;...
          Override configuration file options [example: &#x27;cursor.style=&quot;Beam&quot;&#x27;]
  -h, --help
          Print help
  -V, --version
          Print version
Did not find version 0.16.1-graphics in the output of the command /nix/store/7i7yd6farmqhn2ccyf4sa5q9xlhqgd29-alacritty-0.16.1-graphics/bin/alacritty --version
alacritty 0.16.1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- alacritty-graphics
- alacritty-graphics.terminfo

  :white_check_mark: 2 packages built:

- alacritty
- alacritty.terminfo

---

Error logs: `aarch64-darwin`

alacritty-graphics
<pre>      --daemon
          Do not spawn an initial window
      --working-directory &lt;WORKING_DIRECTORY&gt;
          Start the shell in the specified working directory
      --hold
          Remain open after child process exit
  -e, --command &lt;COMMAND&gt;...
          Command and args to execute (must be last argument)
  -T, --title &lt;TITLE&gt;
          Defines the window title [default: Alacritty]
      --class &lt;general&gt; | &lt;general&gt;,&lt;instance&gt;
          Defines window class/app_id on X11/Wayland [default: Alacritty]
  -o, --option &lt;OPTION&gt;...
          Override configuration file options [example: &#x27;cursor.style=&quot;Beam&quot;&#x27;]
  -h, --help
          Print help
  -V, --version
          Print version
Did not find version 0.16.1-graphics in the output of the command /nix/store/gwqgpzks0974y7kankc19kpmn5p11bfa-alacritty-0.16.1-graphics/bin/alacritty --version
alacritty 0.16.1</pre>
