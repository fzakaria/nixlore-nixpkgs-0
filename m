From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal_1_20: init at 1.20.3
Date: Thu, 30 Jul 2026 22:59:38 +0000
Message-ID: <512881.c5137133002@nixpkgs.nixlore.dev>
In-Reply-To: <512881@nixpkgs.nixlore.dev>
References: <512881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512881#issuecomment-5137133002
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512881`
Commit: `9bb44bdb3febcd2c45c7ae2757e9fd519f58281c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ahk_x11
- oq

  :white_check_mark: 19 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal (crystal_1_20)
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

ahk_x11
<pre>install -D -m 0644 -t /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7/share/mime/packages/ assets/ahk_x11-mime.xml
install -D -m 0644 -t /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7/share/applications/ assets/ahk_x11.desktop
install -D -m 0644 -t /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7/share/applications/ assets/ahk_x11-compiler.desktop
install -D -m 0644 -t /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7/share/applications/ assets/ahk_x11-windowspy.desktop
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7
shrinking /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7/bin/ahk_x11
checking for references to /build/ in /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7...
patching script interpreter paths in /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7
stripping (with command strip and flags -S -p) in  /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 1.0.7 in the output of the command /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7/bin/ahk_x11 --version

Did not find version 1.0.7 in the output of the command /nix/store/z2vhgj22yn5iqfw7h9qiflsc6hl7ifs6-ahk_x11-1.0.7/bin/ahk_x11 --help
</pre>

oq
<pre>Pending:
  OQ::Converters::YAML .deserialize Object with a complex sequence key
  OQ::Converters::SimpleYAML .deserialize Object with a complex sequence key

Failures:

  1) OQ when there is a jq error should return the error and correct exit code
     Failure/Error: error.should eq %(jq: error (at &lt;stdin&gt;:0): Cannot index number with string &quot;name&quot;\n)

       Expected: &quot;jq: error (at &lt;stdin&gt;:0): Cannot index number with string \&quot;name\&quot;\n&quot;
            got: &quot;jq: error (at &lt;stdin&gt;:0): Cannot index number with string (\&quot;name\&quot;)\n&quot;

     # spec/oq_spec.cr:279

Finished in 991.13 milliseconds
199 examples, 1 failures, 0 errors, 2 pending

Failed examples:

crystal spec spec/oq_spec.cr:277 # OQ when there is a jq error should return the error and correct exit code</pre>
