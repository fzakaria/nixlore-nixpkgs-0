From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: server error after sending prompt
Date: Mon, 14 Sep 2026 15:28:43 +0000
Message-ID: <563241.c5666422726@nixpkgs.nixlore.dev>
In-Reply-To: <563241@nixpkgs.nixlore.dev>
References: <563241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563241#issuecomment-5666422726
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm. This seems to be the issue:
```
timestamp=2026-09-14T15:27:52.129Z level=ERROR run=991a1b68 message=failed ref=err_f3ae54dc error="TypeError: undefined is not an object (evaluating 'a.name')" cause="TypeError: undefined is not an object (evaluating 'a.name')\n    at resolve (/$bunfs/root/chunk-5z974vrf.js:2:1659)\n    at a (/$bunfs/root/chunk-5z974vrf.js:2:936)\n    at map (native:1:11)\n    at <anonymous> (/$bunfs/root/chunk-5z974vrf.js:2:1626)\n    at a (/$bunfs/root/chunk-5z974vrf.js:2:1166)\n    at map (native:1:11)\n    at <anonymous> (/$bunfs/root/chunk-5z974vrf.js:2:1626)\n    at a (/$bunfs/root/chunk-5z974vrf.js:2:1166)\n    at map (native:1:11)\n    at <anonymous> (/$bunfs/root/chunk-5z974vrf.js:2:1390)\n    at SystemPrompt.environment (/$bunfs/root/chunk-p5jbh4gq.js:50:13096)\n    at SystemPrompt.environment (definition) (/$bunfs/root/chunk-p5jbh4gq.js:4:14254)\n    at SessionPrompt.run (/$bunfs/root/chunk-p5jbh4gq.js:50:14576)\n    at SessionPrompt.run (definition) (/$bunfs/root/chunk-p5jbh4gq.js:50:10099)\n    at SessionRunState.ensureRunning (/$bunfs/root/chunk-p5jbh4gq.js:50:14545)\n    at SessionRunState.ensureRunning (definition) (/$bunfs/root/chunk-p5jbh4gq.js:2:6720)\n    at SessionPrompt.loop (/$bunfs/root/chunk-p5jbh4gq.js:50:9849)\n    at SessionPrompt.loop (definition) (/$bunfs/root/chunk-p5jbh4gq.js:50:14481)\n    at SessionPrompt.prompt (/$bunfs/root/chunk-pgb5pfcx.js:6:11695)\n    at SessionPrompt.prompt (definition) (/$bunfs/root/chunk-p5jbh4gq.js:50:9462)"
```
