From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.104.7 -> 1.106.3
Date: Thu, 03 Dec 2026 16:56:12 +0000
Message-ID: <596873.c7385693811@nixpkgs.nixlore.dev>
In-Reply-To: <596873@nixpkgs.nixlore.dev>
References: <596873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596873#issuecomment-7385693811
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596873 --additional-package tailscale.passthru.tests --skip-package trayscale`
Commit: `39ed3f560f09ea292ebab16e447c5d3b4ff3b8f5`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tailscale.passthru.tests.go-ipn
- tailscale.passthru.tests.go-tsnet

  ✅ 18 tests built:

- tailscale.passthru.tests.go-cmd-testwrapper
- tailscale.passthru.tests.go-control
- tailscale.passthru.tests.go-derp
- tailscale.passthru.tests.go-drive
- tailscale.passthru.tests.go-feature
- tailscale.passthru.tests.go-k8s-operator
- tailscale.passthru.tests.go-kube
- tailscale.passthru.tests.go-net
- tailscale.passthru.tests.go-other
- tailscale.passthru.tests.go-tstest
- tailscale.passthru.tests.go-tsweb
- tailscale.passthru.tests.go-types
- tailscale.passthru.tests.go-util
- tailscale.passthru.tests.go-wgengine
- tailscale.passthru.tests.go-client
- tailscale.passthru.tests.go-cmd
- tailscale.passthru.tests.go-ssh
- tailscale.passthru.tests.headscale

  ✅ 3 packages built:

- tailscale
- tailscale-nginx-auth (tailscale.passthru.tests.tailscale-nginx-auth)
- tailscale-gitops-pusher

---

tailscale.passthru.tests.go-ipn
<pre>2026/12/03 16:55:03 [v1] HostInfo: {&quot;IPNVersion&quot;:&quot;1.106.3&quot;,&quot;OS&quot;:&quot;linux&quot;,&quot;OSVersion&quot;:&quot;7.3.7&quot;,&quot;Container&quot;:false,&quot;Desktop&quot;:false,&quot;Hostname&quot;:&quot;localhost&quot;,&quot;Machine&quot;:&quot;x86_64&quot;,&quot;GoArch&quot;:&quot;amd64&quot;,&quot;GoArchVar&quot;:&quot;v1&quot;,&quot;GoVersion&quot;:&quot;go1.27.4&quot;}
2026/12/03 16:55:03 NetInfo: NetInfo{varies= ipv6= ipv6os= udp= icmpv4= derp=#0 portmap=? link=&quot;wired&quot; firewallmode=&quot;&quot;}
2026/12/03 16:55:03 got sync send:
&amp;{Version:152 NodeKey:nodekey:2d8b411e93983b61eea20a8413b919ab07fa1a34fca8e016b1ade42850c71c3e Head:KL5DEMGSOTQHTTFYKILUB6QSOH37WCNMU64KN7RBXN7KW63MTBXA MissingAUMs:[[164 1 5 2 88 32 207 196 20 218 10 52 163 193 165 189 26 89 52 60 172 212 200 161 45 185 217 144 22 165 243 37 39 94 225 114 156 119 5 163 1 246 2 129 88 32 195 254 168 160 215 14 222 37 85 153 12 166 13 112 168 160 60 190 98 125 44 159 60 176 226 186 112 147 208 136 78 47 3 130 163 1 1 2 2 3 88 32 18 195 210 201 72 193 243 87 102 145 106 165 173 166 175 84 132 66 59 89 127 231 149 119 13 54 169 70 75 247 129 57 163 1 1 2 2 3 88 32 47 35 144 122 181 123 124 25 10 185 187 190 172 242 77 1 250 211 214 67 181 34 188 132 134 145 115 181 91 222 144 184 23 130 162 1 88 32 18 195 210 201 72 193 243 87 102 145 106 165 173 166 175 84 132 66 59 89 127 231 149 119 13 54 169 70 75 247 129 57 2 88 64 246 88 77 33 133 203 91 165 220 19 230 2 251 181 192 68 111 139 25 27 83 102 203 198 104 139 176 234 130 228 27 122 160 31 112 200 170 139 182 196 4 241 141 131 198 246 57 157 217 151 72 227 91 226 106 155 220 35 76 25 14 61 225 7 162 1 88 32 47 35 144 122 181 123 124 25 10 185 187 190 172 242 77 1 250 211 214 67 181 34 188 132 134 145 115 181 91 222 144 184 2 88 64 39 210 106 220 87 198 116 27 187 149 209 70 29 186 95 71 1 121 33 85 117 227 232 147 222 42 201 0 51 145 25 43 237 15 22 214 214 53 64 100 153 249 91 193 24 48 219 126 207 230 28 62 229 192 202 157 23 40 125 56 91 246 187 12]] Interactive:false}
2026/12/03 16:55:03 [v1] HostInfo: {&quot;IPNVersion&quot;:&quot;1.106.3&quot;,&quot;OS&quot;:&quot;linux&quot;,&quot;OSVersion&quot;:&quot;7.3.7&quot;,&quot;Container&quot;:false,&quot;Desktop&quot;:false,&quot;Hostname&quot;:&quot;localhost&quot;,&quot;Machine&quot;:&quot;x86_64&quot;,&quot;GoArch&quot;:&quot;amd64&quot;,&quot;GoArchVar&quot;:&quot;v1&quot;,&quot;GoVersion&quot;:&quot;go1.27.4&quot;}
2026/12/03 16:55:03 NetInfo: NetInfo{varies= ipv6= ipv6os= udp= icmpv4= derp=#0 portmap=? link=&quot;wired&quot; firewallmode=&quot;&quot;}
FAIL
FAIL	tailscale.com/ipn/ipnlocal	20.748s
?   	tailscale.com/ipn/ipnlocal/ipnlocaltest	[no test files]
ok  	tailscale.com/ipn/ipnlocal/netmapcache	0.067s
ok  	tailscale.com/ipn/ipnserver	0.700s
ok  	tailscale.com/ipn/ipnstate	0.009s
ok  	tailscale.com/ipn/lapitest	0.081s
ok  	tailscale.com/ipn/localapi	0.412s
?   	tailscale.com/ipn/policy	[no test files]
ok  	tailscale.com/ipn/store	0.386s
ok  	tailscale.com/ipn/store/awsstore	0.034s
ok  	tailscale.com/ipn/store/kubestore	0.066s
?   	tailscale.com/ipn/store/mem	[no test files]
FAIL</pre>

tailscale.passthru.tests.go-tsnet
<pre>2026/12/03 16:52:03 LocalBackend state is NeedsLogin; running StartLoginInteractive...
2026/12/03 16:52:03 AuthLoop: state is Starting; done
2026/12/03 16:52:03 tsnet starting with hostname &quot;node&quot;, varRoot &quot;/build/TestPacketFilterFromNetmapcapmap_based_peers_changed1004981705/001/node&quot;
2026/12/03 16:52:03 LocalBackend state is NeedsLogin; running StartLoginInteractive...
2026/12/03 16:52:03 tsnet starting with hostname &quot;node&quot;, varRoot &quot;/build/TestPacketFilterFromNetmapcapmap_based_peers443366905/001/node&quot;
2026/12/03 16:52:03 tsnet starting with hostname &quot;node&quot;, varRoot &quot;/build/TestPacketFilterFromNetmapIP_based_peers3475457433/001/node&quot;
2026/12/03 16:52:03 LocalBackend state is NeedsLogin; running StartLoginInteractive...
2026/12/03 16:52:03 LocalBackend state is NeedsLogin; running StartLoginInteractive...
2026/12/03 16:52:03 AuthLoop: state is Starting; done
2026/12/03 16:52:03 AuthLoop: state is Starting; done
2026/12/03 16:52:03 AuthLoop: state is Starting; done
FAIL
FAIL	tailscale.com/tsnet	82.769s
?   	tailscale.com/tsnet/example/ssh-game	[no test files]
?   	tailscale.com/tsnet/example/tshello	[no test files]
?   	tailscale.com/tsnet/example/tsnet-funnel	[no test files]
?   	tailscale.com/tsnet/example/tsnet-http-client	[no test files]
?   	tailscale.com/tsnet/example/tsnet-services	[no test files]
?   	tailscale.com/tsnet/example/web-client	[no test files]
FAIL</pre>
