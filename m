From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.8.4 -> 2.8.5
Date: Sun, 03 May 2026 18:43:08 +0000
Message-ID: <515722.c4366889671@nixpkgs.nixlore.dev>
In-Reply-To: <515722@nixpkgs.nixlore.dev>
References: <515722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515722#issuecomment-4366889671
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515722`
Commit: `858d9ab7533e96797da7e2ed1d1a9deabd052b4e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- indi-3rdparty.indi-nut
- indi-full-nonfree

  :white_check_mark: 1 package built:

- nut

---

Error logs: `x86_64-linux`

indi-3rdparty.indi-nut
<pre>   60 |         NUT_PORT,
      |         ^~~~~~~~
/build/source/indi-nut/indi_nut.h:66:1: error: expected declaration before &#x27;}&#x27; token
   66 | };
      | ^
/build/source/indi-nut/indi_nut.cpp: In member function &#x27;virtual bool NetworkUPSToolsMonitor::Connect()&#x27;:
/build/source/indi-nut/indi_nut.cpp:53:42: error: &#x27;NUT_USER&#x27; was not declared in this scope
   53 |     nutClient.authenticate(nutMonitorUrl[NUT_USER].getText(), nutMonitorUrl[NUT_PASSWORD].getText());
      |                                          ^~~~~~~~
/build/source/indi-nut/indi_nut.cpp:53:77: error: &#x27;NUT_PASSWORD&#x27; was not declared in this scope
   53 |     nutClient.authenticate(nutMonitorUrl[NUT_USER].getText(), nutMonitorUrl[NUT_PASSWORD].getText());
      |                                                                             ^~~~~~~~~~~~
/build/source/indi-nut/indi_nut.cpp: In member function &#x27;virtual bool NetworkUPSToolsMonitor::initProperties()&#x27;:
/build/source/indi-nut/indi_nut.cpp:71:19: error: &#x27;NUT_USER&#x27; was not declared in this scope
   71 |     nutMonitorUrl[NUT_USER].fill(&quot;NUT_USER&quot;, &quot;NUT Monitor User&quot;, nullptr);
      |                   ^~~~~~~~
/build/source/indi-nut/indi_nut.cpp:72:19: error: &#x27;NUT_PASSWORD&#x27; was not declared in this scope
   72 |     nutMonitorUrl[NUT_PASSWORD].fill(&quot;NUT_PASSWORD&quot;, &quot;NUT Monitor Password&quot;, nullptr);
      |                   ^~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>
