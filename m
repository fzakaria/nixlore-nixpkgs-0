From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flrig: 2.0.09 -> 2.0.10
Date: Mon, 02 Feb 2026 00:33:29 +0000
Message-ID: <472378.c3832377821@nixpkgs.nixlore.dev>
In-Reply-To: <472378@nixpkgs.nixlore.dev>
References: <472378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472378#issuecomment-3832377821
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472378`
Commit: `3b638514a4114d7719a1f09415dfd801a9444f67`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ardopc

  :white_check_mark: 1 package built:

- flrig

---

Error logs: `x86_64-linux`

ardopc
<pre>pktSession.c:2916:6: error: conflicting types for &#x27;L2SENDCOMMAND&#x27;; have &#x27;void(struct _LINKTABLE *, int)&#x27;
 2916 | VOID L2SENDCOMMAND(struct _LINKTABLE * LINK, int CMD)
      |      ^~~~~~~~~~~~~
pktSession.c:287:6: note: previous declaration of &#x27;L2SENDCOMMAND&#x27; with type &#x27;void(void)&#x27;
  287 | VOID L2SENDCOMMAND();
      |      ^~~~~~~~~~~~~
pktSession.c:3067:6: error: conflicting types for &#x27;CONNECTFAILED&#x27;; have &#x27;void(struct _LINKTABLE *)&#x27;
 3067 | VOID CONNECTFAILED(struct _LINKTABLE * LINK)
      |      ^~~~~~~~~~~~~
pktSession.c:2643:6: note: previous declaration of &#x27;CONNECTFAILED&#x27; with type &#x27;void(void)&#x27;
 2643 | VOID CONNECTFAILED();
      |      ^~~~~~~~~~~~~
pktSession.c:3358:6: error: conflicting types for &#x27;CheckForPktData&#x27;; have &#x27;BOOL(int)&#x27; {aka &#x27;int(int)&#x27;}
 3358 | BOOL CheckForPktData(int Channel)
      |      ^~~~~~~~~~~~~~~
In file included from pktSession.c:32:
ARDOPC.h:280:6: note: previous declaration of &#x27;CheckForPktData&#x27; with type &#x27;BOOL(void)&#x27; {aka &#x27;int(void)&#x27;}
  280 | BOOL CheckForPktData();
      |      ^~~~~~~~~~~~~~~
make: *** [&lt;builtin&gt;: pktSession.o] Error 1</pre>
