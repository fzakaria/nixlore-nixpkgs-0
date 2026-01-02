From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] [Backport release-25.11] python3Packages.langchain*: security fix and updates; python3Packages.{uuid-utils,pymongo-search-utils}: init
Date: Fri, 02 Jan 2026 22:09:15 +0000
Message-ID: <475972.c3706305506@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972#issuecomment-3706305506
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475972`
Commit: [`7827f4468876c6428439457faeac022c80593897`](https://github.com/NixOS/nixpkgs/commit/7827f4468876c6428439457faeac022c80593897) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7827f4468876c6428439457faeac022c80593897..pull/475972/head))
Merge: [`c23c4ee4ec36e0b30240006b750d74c20e1d15b4`](https://github.com/NixOS/nixpkgs/commit/c23c4ee4ec36e0b30240006b750d74c20e1d15b4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20667498438

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475972-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5f699z3h2rd3risw4p5q95p2r8k7z5yn-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/sjifz2k0rg1ah16zcr9vrsskasq992mz-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/h5bnjb3vsqd35wxkpbh5q8mglha1p1xm-aider-chat-bedrock-0.86.1 \
  /nix/store/6g3bf0wnw4fdvk2f1b4hwwja2iqqz1m7-aider-chat-bedrock-0.86.1-dist \
  /nix/store/9hrpx2w24wx8pv1pzdrbgfyg3qy4v17k-aider-chat-browser-0.86.1 \
  /nix/store/91rfhjwklxa2bzdi85c4fr082k7ns605-aider-chat-browser-0.86.1-dist \
  /nix/store/4fbz5abpcgx9nc7nhgd50h3164rfjwip-aider-chat-help-0.86.1 \
  /nix/store/jr87llmkm2x88lb99zcp7qlbh9s5swns-aider-chat-help-0.86.1-dist \
  /nix/store/756ydpymnfipllsr47cz9wy1scgf3i1d-aider-chat-playwright-0.86.1 \
  /nix/store/hr2xh4bj52d25k7ywy6b288jnc5szp6n-aider-chat-playwright-0.86.1-dist \
  /nix/store/ygg7apn15rnvxx0lsz7v4wwwwi15xzkl-aider-chat-0.86.1 \
  /nix/store/ck8sq3lissxww9pi7xxys8nbjdkx1qx4-aider-chat-0.86.1-dist \
  /nix/store/zmfwrsgjvkmglnwyaf6w8fa9mc53dhr5-alpaca-8.5.1 \
  /nix/store/g8d9dx5iwhdlkgg2jk7bpnihnsb4d90v-python3.13-atopile-0.12.4 \
  /nix/store/0gisycmnpwnj1phkbidw9z9g8d113gv7-python3.13-atopile-0.12.4-dist \
  /nix/store/sv7bw2cyfilc8c3pyakpnjyjkz3x3s3y-python3.13-crewai-0.203.1 \
  /nix/store/bcjwc1w4hkf59sfj88yd967pp2mw50gx-python3.13-crewai-0.203.1-dist \
  /nix/store/yl158hrpll04xsz8wvw2nai81h7x3rh5-gnome-frog-1.6.0 \
  /nix/store/s5idvnylc435hvdy1hrmhwgvm6fqchja-gpt-cli-0.4.3 \
  /nix/store/1yigyjdm0plp4b8gdaf5lva5p1r5ri54-gpt-cli-0.4.3-dist \
  /nix/store/ms6yxlmjkq9k5ll16v0hdakig781da7s-homeassistant-test-anthropic-2025.11.3 \
  /nix/store/g4g9i9mk239yz77a3rkxrmfghqn9h16p-homeassistant-test-tami4-2025.11.3 \
  /nix/store/f0ckij6hzlx7icbi1vfrphhhc03fsz0v-lacus-1.14.0 \
  /nix/store/d0hq4gx06sn12bfy69r75xq2f1l1c4g9-lacus-1.14.0-dist \
  /nix/store/rzwmspwx5aacb8s330viyabg184w37ak-python3.13-langgraph-cli-0.4.7 \
  /nix/store/ha182ajpxmmhh1yhn8fv6pclly8alhds-python3.13-langgraph-cli-0.4.7-dist \
  /nix/store/95j5j91xpcsx7fpbi9q140d0dc94qz7z-mcp-nixos-1.0.3 \
  /nix/store/6s4lbbxycwmkyjh0c4fh9kirw5fhb8n5-mcp-nixos-1.0.3-dist \
  /nix/store/7dcyqfmahs78hhfkzr4j516gvrsrmnbq-python3.13-mlflow-3.3.1 \
  /nix/store/78b0qbf5jjidhxzb5qv56p8d5czrxnv4-python3.13-mlflow-3.3.1-dist \
  /nix/store/ing9679qdrwxqc4x99zbk9kdxvgcax9r-newelle-1.0.1 \
  /nix/store/vd4imniwf3bgl8ygacq4h4hcljnjq64s-python3.13-open-interpreter-0.4.2 \
  /nix/store/bs45dwys02n6s10iaccis19f8pd81hnn-python3.13-open-interpreter-0.4.2-dist \
  /nix/store/3c6bq2wgpbwj368c4wzzd2lhc8hi3l2c-open-webui-0.6.38 \
  /nix/store/gd7w2vdfp8rzvv2q7asxd8f21k831ggr-open-webui-0.6.38-dist \
  /nix/store/kcklk0m0cib1nd19hqkv9isl1spllsb8-pentestgpt-unstable-2023-06-27 \
  /nix/store/ipk8aq2k929i926l9yhavrwysnv3x6pr-pentestgpt-unstable-2023-06-27-dist \
  /nix/store/pm3ssqmgny2rp6i8j3yir6ajwak3msny-python3.12-anthropic-0.75.0 \
  /nix/store/6q2x537h1ryp1zpsld5641nqilwdj88r-python3.12-anthropic-0.75.0-dist \
  /nix/store/fqx9f1xf3k6zqgj2gsvshq9khm1d475g-python3.12-chatlas-0.13.2 \
  /nix/store/1l6yyn3drin8qjq78mr2zz2y5p4g8c1q-python3.12-chatlas-0.13.2-dist \
  /nix/store/78b586ajpbi8a39ava5ygg4jbfgiirr0-python3.12-chromadb-1.3.5 \
  /nix/store/sxsjwz9czyj0qycablhljjn322faxngv-python3.12-chromadb-1.3.5-dist \
  /nix/store/lz50wx4l5cv16q1qysmy6zq77psmgnw0-python3.12-crewai-0.203.1 \
  /nix/store/m6wvxipdq42km82ykk4bid4rr670idan-python3.12-crewai-0.203.1-dist \
  /nix/store/77jsm3fv6gh9di66g6rhs60xwiblrxm8-python3.12-databricks-sdk-0.67.0 \
  /nix/store/hqsrj30k1hci2apqmgx19khf9lqzd9mq-python3.12-databricks-sdk-0.67.0-dist \
  /nix/store/37v7j9x1188dkcpzclf3jlnyfvl1vv2d-python3.12-google-genai-1.54.0 \
  /nix/store/m9h6jwxzg25r4ackv7dnic0qc5rx3crs-python3.12-google-genai-1.54.0-dist \
  /nix/store/jr1ld6c2ki4rjg1c5n7z4b6yvc0h2zj2-python3.12-great-tables-0.20.0 \
  /nix/store/5llk9xs42miis0a169m12cc9fxgblnf3-python3.12-great-tables-0.20.0-dist \
  /nix/store/r9a9nq3nvzr7qyyd302lyjswrjyb36jp-python3.12-groq-1.0.0 \
  /nix/store/bkdr0wp450prqdfw11w80m9yd06iac34-python3.12-groq-1.0.0-dist \
  /nix/store/zbhz3vlg3w1hhs0r6d4n5f04ggzv5kw7-python3.12-instructor-1.11.3 \
  /nix/store/132znpi8v3vs1cw3fryslzpq7f9y1pyg-python3.12-instructor-1.11.3-dist \
  /nix/store/bmxfjpwwkcvkg7qz2hnwig8cjfgf981y-python3.12-jupysql-plugin-0.4.5 \
  /nix/store/9kp8ib5dxqrsq1j8sy7nd79j1qx7a7b4-python3.12-jupysql-plugin-0.4.5-dist \
  /nix/store/igabjzckyi4dhzvj3zzwfjsai7wh7557-python3.12-jupysql-0.11.1 \
  /nix/store/jbljymhfhk5kmajlnr68qm1l30a4r5qm-python3.12-jupysql-0.11.1-dist \
  /nix/store/ppr5myxcdni1yv43zwydcvk848l69nlz-python3.12-kserve-0.16.0 \
  /nix/store/njlr1pr8lfqwvcwil4f18faw7a4y2gq4-python3.12-kserve-0.16.0-dist \
  /nix/store/4a24ccjka2is80bdxzrd70fz7x11g5sc-python3.12-lacuscore-1.20.1 \
  /nix/store/r4zc4ljb3lqdkh63s7hhab84ciacz6ai-python3.12-lacuscore-1.20.1-dist \
  /nix/store/rawggcyxr5kvzsm8rvfafs2qrkqahy90-python3.12-langchain-anthropic-1.3.0 \
  /nix/store/7hx562m2hmnq4ql2rbqhxry3r2vz2nvq-python3.12-langchain-anthropic-1.3.0-dist \
  /nix/store/n20243696fmkk5jmbivb9gnbk6vdnryp-python3.12-langchain-aws-1.1.1 \
  /nix/store/kqr0lk9qbj5r8v6s9jwf6n1w9m5jxdkf-python3.12-langchain-aws-1.1.1-dist \
  /nix/store/kmjha06magxzn71l5g4khhn9zm1ngs9g-python3.12-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/1c1dxvanai2s25axqjpfzc6zqpa9qx6b-python3.12-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/7w7hf4nglhbv886wvcirq8k0ybrf7m9z-python3.12-langchain-chroma-1.0.0 \
  /nix/store/fq4xd8jbgpd0acywkb26jmzfv3m8c6s1-python3.12-langchain-chroma-1.0.0-dist \
  /nix/store/7950xiisb73y35x8kzpv1dbilqmfikjv-python3.12-langchain-classic-1.0.1 \
  /nix/store/nrff3qs70163p6j4li10pk5hwlghw0j6-python3.12-langchain-classic-1.0.1-dist \
  /nix/store/sjfj9i3pj17rcmg9rjslb858dcvlvwb5-python3.12-langchain-community-0.4.1 \
  /nix/store/hmw89m11cf0br99f0mkjm1bl1abbqqcy-python3.12-langchain-community-0.4.1-dist \
  /nix/store/x7l9h8p5z2xf1rwjymmsisgkvn0n9j6j-python3.12-langchain-core-1.2.5 \
  /nix/store/w5l75sf48gfzimcwlhbvzp0h16ga361z-python3.12-langchain-core-1.2.5-dist \
  /nix/store/rwn1g7pg5xrwac39lbvvipyk4d4bj3sp-python3.12-langchain-deepseek-1.0.1 \
  /nix/store/a7fd9ryg49kai454gx5c4h08wr49vz5l-python3.12-langchain-deepseek-1.0.1-dist \
  /nix/store/gbzr03rgx39awarf2nz7pil2k0rw2mm6-python3.12-langchain-experimental-0.4.0 \
  /nix/store/wqrz8nv0in4qhrvc8snjshij06jflvq9-python3.12-langchain-experimental-0.4.0-dist \
  /nix/store/k423xj3g4p90l4z3srm0d66r9rbb6rkq-python3.12-langchain-fireworks-1.1.0 \
  /nix/store/rvdqz7p06z4xizfhpsmp9vq3wlpbb7rg-python3.12-langchain-fireworks-1.1.0-dist \
  /nix/store/d8z4nhlmni5qvd994qf1h00ip0d277md-python3.12-langchain-google-genai-4.1.1 \
  /nix/store/1r448xz23izkkb48083ypp3w36dy1y3w-python3.12-langchain-google-genai-4.1.1-dist \
  /nix/store/5n9hhxb28i0phlfsdjzxfk8wgirbxvb4-python3.12-langchain-groq-1.1.1 \
  /nix/store/7qnfzmqxcgbwb5l4h85xcbdxv5r7q81y-python3.12-langchain-groq-1.1.1-dist \
  /nix/store/hb5frk2wdgq9iynmjbq7gkjxwkwjhn62-python3.12-langchain-huggingface-1.2.0 \
  /nix/store/9yizbf55pv0d7j2nayrvqk2pn1pcxml3-python3.12-langchain-huggingface-1.2.0-dist \
  /nix/store/jaywffkn894ycb0bhkl1x02z8l2l3kyn-python3.12-langchain-mistralai-1.1.1 \
  /nix/store/arc2aif5b1w8lddsyv93kwxzjsm2m159-python3.12-langchain-mistralai-1.1.1-dist \
  /nix/store/cf4i5087vn5s95l5ixknr4q69xfm28c0-python3.12-langchain-mongodb-0.8.0 \
  /nix/store/3y7nvgwp4r2czw74a3v57sq83bigbpbq-python3.12-langchain-mongodb-0.8.0-dist \
  /nix/store/i2kdlb39gllmsflj8p7g3wvim4qv6iw9-python3.12-langchain-ollama-1.0.0 \
  /nix/store/p58jv514hvym9njn1j1dk7p7yzkah56w-python3.12-langchain-ollama-1.0.0-dist \
  /nix/store/q5kw8j9kxg6wz8z54f6q076gvy5i181f-python3.12-langchain-openai-1.1.6 \
  /nix/store/hdpg4zwja9lc8pcpqj4s8bi11v8fhpjr-python3.12-langchain-openai-1.1.6-dist \
  /nix/store/49pv1cdlbqpyzfc0j4mav4g292p215mw-python3.12-langchain-perplexity-1.0.0 \
  /nix/store/sxkwklviqrvz0g34nr57d5bqz93b2qkf-python3.12-langchain-perplexity-1.0.0-dist \
  /nix/store/ck1ghzffl434shmddiypggddyj35nbkx-python3.12-langchain-tests-1.1.2 \
  /nix/store/gx66nk6i8ydmia3g5rrci9ajrxdkk12a-python3.12-langchain-tests-1.1.2-dist \
  /nix/store/8kw3azzjdl05xbn4jlwz9dqjq7hl8v1i-python3.12-langchain-text-splitters-1.1.0 \
  /nix/store/p1n5185sl51zg6af44zj1r8xb79w4w6m-python3.12-langchain-text-splitters-1.1.0-dist \
  /nix/store/lr9gysr98z7lsvgpx7j79np0si0nnw84-python3.12-langchain-1.2.0 \
  /nix/store/cvkybgxb2ja4yfg0l6cidcg220yal2ak-python3.12-langchain-xai-1.1.0 \
  /nix/store/lkqdaw1r9siwm0gfznlmzyhbm8yb2dbf-python3.12-langchain-xai-1.1.0-dist \
  /nix/store/ksrsi3lj9lix4skghs17vmabj9gm3nql-python3.12-langchain-1.2.0-dist \
  /nix/store/vj53fvskkir95wx9prpb0m2cz7xchz49-python3.12-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/8rs44fkvshk7s2cwf478ca1m3i8dfi36-python3.12-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/bj0pny2gb9lj62mngmhjzicvv55dclmg-python3.12-langgraph-checkpoint-postgres-3.0.0 \
  /nix/store/m8mh3dan9cj7m7h6hmvqdr74l0508y15-python3.12-langgraph-checkpoint-postgres-3.0.0-dist \
  /nix/store/7bp4387k0g7vfm4n2f3ladbwza87p5wg-python3.12-langgraph-checkpoint-sqlite-3.0.0 \
  /nix/store/0c55447nq8372niz1zrccvq87zaz4r5b-python3.12-langgraph-checkpoint-sqlite-3.0.0-dist \
  /nix/store/vn8ah8lk846rxqqifa9bl3zs71ld8fk0-python3.12-langgraph-checkpoint-3.0.0 \
  /nix/store/w0xnwcqlkdj45yms717x8ksiaz50fxfw-python3.12-langgraph-checkpoint-3.0.0-dist \
  /nix/store/cav9vh7rdi92mhg5lrifkl73zx653xj5-python3.12-langgraph-cli-0.4.7 \
  /nix/store/m25z0jkiy2zlxwwgkyzmy171nskd0rw1-python3.12-langgraph-cli-0.4.7-dist \
  /nix/store/lnr6sninq5xcqal9sjx6hwxqin41y53p-python3.12-langgraph-prebuilt-1.0.5 \
  /nix/store/b39kd5i2yg1gp6n5kxshlrgr3zvkdj8y-python3.12-langgraph-prebuilt-1.0.5-dist \
  /nix/store/z02p1fgral4cyrfbsc660hflmg2iz1mf-python3.12-langgraph-runtime-inmem-0.18.0 \
  /nix/store/1q20rxy9cgjfivpgivpzfnf7mv5msb7f-python3.12-langgraph-runtime-inmem-0.18.0-dist \
  /nix/store/48ajdll6ymbs7ianbqk7npign2p7zpnd-python3.12-langgraph-sdk-0.3.1 \
  /nix/store/v9j514mzsx17454p655lfvshflbx4wyy-python3.12-langgraph-sdk-0.3.1-dist \
  /nix/store/6r7my1wiawak65mb9bvg73zps7p68pc1-python3.12-langgraph-store-mongodb-0.1.1 \
  /nix/store/5r7w1lr838143sdm475xka19nl2rdcy9-python3.12-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/5pdapnchb88wzwi2b1vsy9qa5jj6dinm-python3.12-langgraph-1.0.5 \
  /nix/store/4a2v4vjjk387k3v7jdx2lwh5nffxm5kp-python3.12-langgraph-1.0.5-dist \
  /nix/store/yagddiy7s5vzsyak5jg03c5nzd8vx8sq-python3.12-langsmith-0.4.41 \
  /nix/store/4lm89vys20lpy09vv00160zrfvi52aff-python3.12-langsmith-0.4.41-dist \
  /nix/store/d1bb9ykiy57rkm3dwjfzyrc4k2cz2pig-python3.12-llama-index-cli-0.5.3 \
  /nix/store/6l0i32cjxahy7zjkm6xicc7kpjnhb18w-python3.12-llama-index-cli-0.5.3-dist \
  /nix/store/hm2dd77k3ncfw27hqvxyhpbj6820dfx4-python3.12-llama-index-vector-stores-chroma-0.5.3 \
  /nix/store/1rh2jgr651hiv6j9mn20fnnk60079n33-python3.12-llama-index-vector-stores-chroma-0.5.3-dist \
  /nix/store/5rx5kdka34llbvjap00bngmgw3ywg2s6-python3.12-llama-index-0.14.8 \
  /nix/store/a5kifyxlj5jd3ld1syawsc8b6zazv5fc-python3.12-llama-index-0.14.8-dist \
  /nix/store/dxffysm5b3h4cvklp8r176avwli87kww-python3.12-llm-anthropic-0.20 \
  /nix/store/8wgv5xvh4iv8ygqckfrcycifjrs7ckg0-python3.12-llm-anthropic-0.20-dist \
  /nix/store/g2vhhjv6j7znfdh4jp4p0ffibkvnh1wh-python3.12-llm-groq-0.9 \
  /nix/store/gasgp9fadiklm415xwbxiq6n29r7lwmn-python3.12-llm-groq-0.9-dist \
  /nix/store/ahisw6s97sbakvv97m3gmms7phhqg607-python3.12-markitdown-0.1.3 \
  /nix/store/spm9fyc7zmmn3v0vrq20yq4qx23xbm56-python3.12-markitdown-0.1.3-dist \
  /nix/store/1df0cz2kg981f0k5rkxmmdczkacan1cb-python3.12-mlflow-3.3.1 \
  /nix/store/4v9zns0bcix5ialx5i7c63xh38hsj5bl-python3.12-mlflow-3.3.1-dist \
  /nix/store/i8dk0mmnpbfr67wggxxfxjvr8bj9xyd5-python3.12-mmcv-2.2.0 \
  /nix/store/s0k550z0cazr1xxsfc874crq4lb6sxqn-python3.12-mmcv-2.2.0-dist \
  /nix/store/ai654ys7ni57ybb9k3dj6f0xddzi7zza-python3.12-mmengine-0.10.7 \
  /nix/store/a65axb8n8dx1h4q3a02hbkl09m9vwnqw-python3.12-mmengine-0.10.7-dist \
  /nix/store/rcwic1mzdxrx84gzbfvzgl4lw79l6wgq-python3.12-open-interpreter-0.4.2 \
  /nix/store/b5bz3gsb9cxwjzp0bn5b0brzvxz00fp8-python3.12-open-interpreter-0.4.2-dist \
  /nix/store/p1g19v2qldpqiqkla0spkv4cq4ppwycd-python3.12-outlines-1.2.3 \
  /nix/store/bm94yw2rysikzzdfmbs34kxgcvc3qkdd-python3.12-outlines-1.2.3-dist \
  /nix/store/q0zpjiqrs7cmyrv4dkjmwif5ih7142vs-python3.12-ploomber-core-0.2.27 \
  /nix/store/kfv3bidbgg052xsr21c3hs66x1wknf0p-python3.12-ploomber-core-0.2.27-dist \
  /nix/store/wb80xrssak64xkg42631dj85jzdyrnfm-python3.12-ploomber-extension-0.1.1 \
  /nix/store/y46gf6djmkvklxab8w2gpq2p15jckgrn-python3.12-ploomber-extension-0.1.1-dist \
  /nix/store/w6mpkwi3gvb772l40ajby5pnl52g6r86-python3.12-posthog-6.7.0 \
  /nix/store/gpmx8syjrvhjmhczf8z9fy0gfsyig3av-python3.12-posthog-6.7.0-dist \
  /nix/store/ds55lnh2a9n0w9n0pvh28a710yy3689x-python3.12-pymongo-search-utils-0.1.0 \
  /nix/store/l1s57if0al3zw20aqdpn4z890ly49g0c-python3.12-pymongo-search-utils-0.1.0-dist \
  /nix/store/ablav4iqn1c3xchlj5765cilm8dk76jj-python3.12-pypasser-0.0.5 \
  /nix/store/h59srks0lq1z62qwpcirfca7j5c46n41-python3.12-pypasser-0.0.5-dist \
  /nix/store/c96d01xnmnpbxkk60cmn09kl29apia9d-python3.12-sagemaker-mlflow-0.1.1 \
  /nix/store/zg1gq7m3wha3ls0d4jpxpp2brfyblv3a-python3.12-sagemaker-mlflow-0.1.1-dist \
  /nix/store/vrsvh6i5h108xvxb0hd4cvaf7r3a1118-python3.12-shiny-1.5.0 \
  /nix/store/kc48nwjg5rq0p6qh7dj7ansa3p8invgv-python3.12-shiny-1.5.0-dist \
  /nix/store/dgvw93sr6dvsjshaqa9la7xfrkmsz91g-python3.12-speechrecognition-3.14.3 \
  /nix/store/kbmd2mxl9sajclqdwjxic0halk5384vi-python3.12-speechrecognition-3.14.3-dist \
  /nix/store/5vn5pp4ikfr5864y19xn3i498i4r029g-python3.12-tami4edgeapi-3.0 \
  /nix/store/1hdqlkhgqhcq89rxvpk421dgcg5xmqgk-python3.12-tami4edgeapi-3.0-dist \
  /nix/store/98ylw5jdngiw1y2gay0q7pp0px72n50j-python3.12-torchrl-0.10.1 \
  /nix/store/d6dbhaz9ay0shnjr02s3lk8gjq0kg4gw-python3.12-torchrl-0.10.1-dist \
  /nix/store/1d9n7ncw94vfggcxkm4vy1sfcsi7ynn1-python3.12-torchtune-0.6.1 \
  /nix/store/wl4kmvr67xrms3pfj556y2blcvbs20qy-python3.12-torchtune-0.6.1-dist \
  /nix/store/w1knr662blsiddvvfqpws39sspq7fv77-python3.12-uuid-utils-0.12.0 \
  /nix/store/fa5jmimjcbw2m43vr2fqmklvrglbx1vg-python3.12-uuid-utils-0.12.0-dist \
  /nix/store/1vqrm9hpvp8m5w68bfzcyadx0q4kp2zv-python3.13-anthropic-0.75.0 \
  /nix/store/b2ysjp0rwf86rpff7vr8g68dbqdd5dqy-python3.13-anthropic-0.75.0-dist \
  /nix/store/iqkk9zjqkcwd16y3qm7xbywkzgb40xjn-python3.13-chatlas-0.13.2 \
  /nix/store/g1d0vgxsz29schl48zxf16k8l5nrjphz-python3.13-chatlas-0.13.2-dist \
  /nix/store/c77v2ihc7yv4abcfvigdbgkcqq1blgb6-python3.13-chromadb-1.3.5 \
  /nix/store/97nw2hhb6pddx29ghf0q7xv3w751h568-python3.13-chromadb-1.3.5-dist \
  /nix/store/ipx3i1pywr91r138jgsv296nqlrqq0i0-python3.13-databricks-sdk-0.67.0 \
  /nix/store/yyq50znazngg645z5zb4h715anrfjlb3-python3.13-databricks-sdk-0.67.0-dist \
  /nix/store/8gxllk3w4803mgdqj465na836i39vnqr-python3.13-google-genai-1.54.0 \
  /nix/store/bmcw46614bkz2rf6x5ps4i2v2i2xymhv-python3.13-google-genai-1.54.0-dist \
  /nix/store/97n9vc6ccxwrgzlrhkhqfn80dxz4ld1b-python3.13-great-tables-0.20.0 \
  /nix/store/r7sm8dzc23fd2vflpbgpw7y27nmxbqqp-python3.13-great-tables-0.20.0-dist \
  /nix/store/79r77p3yfqisnkrxxnar0kf5iqx9fgxh-python3.13-groq-1.0.0 \
  /nix/store/xklybk2fl030q6zkzd01v13fhklwd781-python3.13-groq-1.0.0-dist \
  /nix/store/1w9xakdbkb15rslp896pi7fc3k02mgjw-python3.13-instructor-1.11.3 \
  /nix/store/2vd4v1j7fzdyj0kycfrkmi20y9964n72-python3.13-instructor-1.11.3-dist \
  /nix/store/r87pyl5bdglhdimz3snd74yr17kfl0q0-python3.13-jupysql-plugin-0.4.5 \
  /nix/store/1zmqzsjh4j7iadzyn84lmwjn8vxjndpr-python3.13-jupysql-plugin-0.4.5-dist \
  /nix/store/q3lyjz2mxh51m75fcbhyvya9lrwmzx5n-python3.13-jupysql-0.11.1 \
  /nix/store/dl47jb8h94ymzmwlf56gsgpf7hlml3d9-python3.13-jupysql-0.11.1-dist \
  /nix/store/igjc9zjl65acvm2q15lbgjk2yzkiacy9-python3.13-kserve-0.16.0 \
  /nix/store/hghrg55kfhqxcrdard3sgd980mfd5y5i-python3.13-kserve-0.16.0-dist \
  /nix/store/dirwlzpriqbb06ah44ihslk82c7sg34a-python3.13-lacuscore-1.20.1 \
  /nix/store/9i8n3dj5njwhvmdsm596r17mg854vr16-python3.13-lacuscore-1.20.1-dist \
  /nix/store/x93zjv8y2m14mllb4nw55cvni5i17833-python3.13-langchain-anthropic-1.3.0 \
  /nix/store/7f3m3qjs90ci6dql8dqhwhla1yqvs5n2-python3.13-langchain-anthropic-1.3.0-dist \
  /nix/store/jp795bbd67rcm10q5mp268k10bws3y0w-python3.13-langchain-aws-1.1.1 \
  /nix/store/kas4p9qi0jv8d2wc4zcyg7g6mdp28nab-python3.13-langchain-aws-1.1.1-dist \
  /nix/store/frs0fljc4xikcapbz0i4mw27xyy1ackg-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/0snxqvfkd71vq9j2navvapd9lb5bsk1y-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/isjw3qfznylxd2rs9hwb5jiz47khhgnl-python3.13-langchain-chroma-1.0.0 \
  /nix/store/nsjiqdnc9y59phm7ly03qd4030d447q5-python3.13-langchain-chroma-1.0.0-dist \
  /nix/store/31piy3g338rczi5z1lwmmd2vvkqqx7k8-python3.13-langchain-classic-1.0.1 \
  /nix/store/xmpymqd1r92fagcn3csyxmzh5pcl663h-python3.13-langchain-classic-1.0.1-dist \
  /nix/store/ncg6fwxjahbkhiz0q5346vg3cdgg9div-python3.13-langchain-community-0.4.1 \
  /nix/store/q5ylcca1r8qxr6866nv0030df669apml-python3.13-langchain-community-0.4.1-dist \
  /nix/store/s39nqdxdw8d529lbyl2v2cqkb3g2r53z-python3.13-langchain-core-1.2.5 \
  /nix/store/185sf3c27hgn89mvpi8w6xinm9jg060i-python3.13-langchain-core-1.2.5-dist \
  /nix/store/v9jqaza4ldzc7vx1h1j2idz7s9dqaqkr-python3.13-langchain-deepseek-1.0.1 \
  /nix/store/ynqydmg0nq26rpbif3nxisypwy88jc6v-python3.13-langchain-deepseek-1.0.1-dist \
  /nix/store/5bfixri75w59a5cnr0wkbjbamnra0qxl-python3.13-langchain-experimental-0.4.0 \
  /nix/store/mfzcspn62ddkl0rabk24c63jp6pivffs-python3.13-langchain-experimental-0.4.0-dist \
  /nix/store/ggjxd5jhbwk3vqjd9am7jm2acvv818bz-python3.13-langchain-fireworks-1.1.0 \
  /nix/store/a1k4b7p6fjxanphsas1pmirgwrj26b55-python3.13-langchain-fireworks-1.1.0-dist \
  /nix/store/494l1xcvsipkyk3wily100qnplsr53yj-python3.13-langchain-google-genai-4.1.1 \
  /nix/store/ydz1fqaw1bcr0570fwkcbaf8203qrw1r-python3.13-langchain-google-genai-4.1.1-dist \
  /nix/store/jhhjzyhdhvry1bwjr0sg2zzxrmxpvdjl-python3.13-langchain-groq-1.1.1 \
  /nix/store/i993yp0hvznn2cdznvvz0pn8h9xl9bin-python3.13-langchain-groq-1.1.1-dist \
  /nix/store/pxhl0sln7ym1z7507yfxj51cclm6vkzr-python3.13-langchain-huggingface-1.2.0 \
  /nix/store/d51wl94xmfd9dvznswr30yifx8ablv48-python3.13-langchain-huggingface-1.2.0-dist \
  /nix/store/4wksr9111kc3gfzbxzw1rcrlgzszv4w7-python3.13-langchain-mistralai-1.1.1 \
  /nix/store/ivn8rp9smdsnrzn4mp5yw6y1qw4hq71r-python3.13-langchain-mistralai-1.1.1-dist \
  /nix/store/rbd4y484n13yrdk0n19lqmj26q382cbh-python3.13-langchain-mongodb-0.8.0 \
  /nix/store/kpas3zvz1vb9mdlcfn9v815sq73j9c5n-python3.13-langchain-mongodb-0.8.0-dist \
  /nix/store/c32zjb5cxnsjirqwqf7bp6rhd23by8z1-python3.13-langchain-ollama-1.0.0 \
  /nix/store/x5h20p9p6l93ry2w66l48lg1ww3xknp0-python3.13-langchain-ollama-1.0.0-dist \
  /nix/store/5figj30wfzc9psggw8xsfs6sa40aq124-python3.13-langchain-openai-1.1.6 \
  /nix/store/3jrhg1avqq730m8dw9rpipj9j2j5p7an-python3.13-langchain-openai-1.1.6-dist \
  /nix/store/956m21d1922ajvcivcj5jgbfx5k6l97q-python3.13-langchain-perplexity-1.0.0 \
  /nix/store/i6gv1slnlghmhpyl9w7556s2dadpksnk-python3.13-langchain-perplexity-1.0.0-dist \
  /nix/store/7mp1ni47s8z1ajbivglb28j7fdfvadnf-python3.13-langchain-tests-1.1.2 \
  /nix/store/a42a6f5171dk3ci2ymbfc9q2cg38snhg-python3.13-langchain-tests-1.1.2-dist \
  /nix/store/iz8mw9ax11rpbbkgrxgd70zwd92bqnyv-python3.13-langchain-text-splitters-1.1.0 \
  /nix/store/z1ky4ndny0hpqlk9r5qi7nw8agczsbkz-python3.13-langchain-text-splitters-1.1.0-dist \
  /nix/store/aq65s5p5r66a26wh93a696n2hk6nyfg6-python3.13-langchain-1.2.0 \
  /nix/store/217pf5cp4m0sznyj7hmr2l4plvjlzsq2-python3.13-langchain-xai-1.1.0 \
  /nix/store/5q7hi0bnjjfv491z4k32g105nba1chnv-python3.13-langchain-xai-1.1.0-dist \
  /nix/store/8qcacq1yjrilayv332hxxmhdnpbrdjin-python3.13-langchain-1.2.0-dist \
  /nix/store/vb1c953809v44v4yifai9f4gvqw2m7wp-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/x0djffd3phcsj6bqwchlihaa6mj8c5ls-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/p5gza0rbq01qma0mi3gfvkmz3l6ai669-python3.13-langgraph-checkpoint-postgres-3.0.0 \
  /nix/store/vxa7yikpzxpr3drh0ddac4rjjzgiw2hz-python3.13-langgraph-checkpoint-postgres-3.0.0-dist \
  /nix/store/04yg1xxar89s57rsg2dvrrpa8pn0rl51-python3.13-langgraph-checkpoint-sqlite-3.0.0 \
  /nix/store/qirp8lp1jhx2jqnphgg618bz1vpxil6a-python3.13-langgraph-checkpoint-sqlite-3.0.0-dist \
  /nix/store/31rnciyhkbs20a764d08sl1r3czk3fb2-python3.13-langgraph-checkpoint-3.0.0 \
  /nix/store/xyqbvglvgbnb1wqvndg56vrjai63pc2v-python3.13-langgraph-checkpoint-3.0.0-dist \
  /nix/store/s1lc7rbb3a4vpyg5sg3dggqh42za2gb3-python3.13-langgraph-prebuilt-1.0.5 \
  /nix/store/q062k98vr7lc3jlc5x8kxl0q55n9fvix-python3.13-langgraph-prebuilt-1.0.5-dist \
  /nix/store/8a0va98sjhynx4059qa59f21wb57a9dd-python3.13-langgraph-runtime-inmem-0.18.0 \
  /nix/store/pk859f1fxz5zg1vzb4wf3qgl2j3z5jav-python3.13-langgraph-runtime-inmem-0.18.0-dist \
  /nix/store/w194dniyixyi7l5l74dd53d7px57ixqb-python3.13-langgraph-sdk-0.3.1 \
  /nix/store/z6m0pbzvm8cxl7jnb39927pm8089wzjk-python3.13-langgraph-sdk-0.3.1-dist \
  /nix/store/xcc73g75cpxr6kb2c4m75l2i2jy3d19c-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/53rik8imnpjq37f9r7wjll1alnpl6hxc-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/m8mz28rnc69xad1aww9g5n8cc9lr4gr6-python3.13-langgraph-1.0.5 \
  /nix/store/bz8qgxh4zg2z05ir53ywl9fl3bjkwp2p-python3.13-langgraph-1.0.5-dist \
  /nix/store/x1fdxmf6hhs2r6hbikfn07dlri4xn68s-python3.13-langsmith-0.4.41 \
  /nix/store/j0b1372f609r5xh211maifygpj2jkpbs-python3.13-langsmith-0.4.41-dist \
  /nix/store/x1ihdrhhmg58v1spn8f0y1d9gwh37gj4-python3.13-llama-index-cli-0.5.3 \
  /nix/store/wjg7fyp4hb9l73sibn2zd4nyxq0b1czf-python3.13-llama-index-cli-0.5.3-dist \
  /nix/store/r7ayz71r1yvdyhyii8h9s7fdg3hb05mp-python3.13-llama-index-vector-stores-chroma-0.5.3 \
  /nix/store/39zybshgjrr10ygafjqh3w22a0n74sli-python3.13-llama-index-vector-stores-chroma-0.5.3-dist \
  /nix/store/qxb4c8v70adhvkli42rm7vpvsmwsnwh6-python3.13-llama-index-0.14.8 \
  /nix/store/xnyif9111rnzj6p6vzaalzbdz16ghsa3-python3.13-llama-index-0.14.8-dist \
  /nix/store/bsm0ja52nwgi1hv3kqdwdh7z1xna33gw-python3.13-llm-anthropic-0.20 \
  /nix/store/krhnsk5r21i89149pd101ma7xh3a77s6-python3.13-llm-anthropic-0.20-dist \
  /nix/store/95cy35mnm6yxbycwbxnf5nacxxghr0yq-python3.13-llm-groq-0.9 \
  /nix/store/ajyyzfzml9ljijij4sv1xnqxd7mk337j-python3.13-llm-groq-0.9-dist \
  /nix/store/bapcnpskzlyk3fwgrpcslpdh1gq58301-python3.13-markitdown-0.1.3 \
  /nix/store/3bb8yzldv598y54k11wymsk5946h7vzd-python3.13-markitdown-0.1.3-dist \
  /nix/store/nzf1ffl26ivl0sggycvbgp5i2c8ypc3c-python3.13-mlflow-3.3.1 \
  /nix/store/i6yb7l3ag2gkvn0c72h18pn87wr9adrp-python3.13-mlflow-3.3.1-dist \
  /nix/store/imz8bhx3mq1mipfb9r955wqc61gl01hb-python3.13-mmcv-2.2.0 \
  /nix/store/l92glx32lb7lhsgfz6rzjpfxrdz9p58f-python3.13-mmcv-2.2.0-dist \
  /nix/store/zzxpmsih6gy86yxgrhw2ydn1bp3aabz2-python3.13-mmengine-0.10.7 \
  /nix/store/25wqc55hb4i0haq19s14yx6kk5y3k07m-python3.13-mmengine-0.10.7-dist \
  /nix/store/7yq518as66v60qyzhw3gz45k8smgi7il-python3.13-outlines-1.2.3 \
  /nix/store/fhssym394lyi2r8dlkkj4v7vmkf4c7fg-python3.13-outlines-1.2.3-dist \
  /nix/store/q841rd6pwyhqnrq4wfqmifndf3v4qwyy-python3.13-ploomber-core-0.2.27 \
  /nix/store/j55pv2yvaf42j78bhx09mk2w62wlsjgc-python3.13-ploomber-core-0.2.27-dist \
  /nix/store/liwagv7py89l00i1ihwxhc8143z7r1wp-python3.13-ploomber-extension-0.1.1 \
  /nix/store/1dlb9z1lra3x90vmn334ila8kxcmv1zx-python3.13-ploomber-extension-0.1.1-dist \
  /nix/store/lpkn8gdrwgxi6044qgf0n8iylzyppk89-python3.13-posthog-6.7.0 \
  /nix/store/lji57r0x2f8rz9zyf85jagrhdx82v04d-python3.13-posthog-6.7.0-dist \
  /nix/store/darczm44jl63rf9q5rcgpq8cn7lb92mp-python3.13-pymongo-search-utils-0.1.0 \
  /nix/store/bif66hag52a1d7w25bd3n0hml07g4qfa-python3.13-pymongo-search-utils-0.1.0-dist \
  /nix/store/r8mb8hx8w2fyhrhdxd88zfdv4pkdf1fi-python3.13-pypasser-0.0.5 \
  /nix/store/vzqvy60fqxzb0nqj2a56x00wgkj8xw7f-python3.13-pypasser-0.0.5-dist \
  /nix/store/y957cgbaaz10ijmn89xrmayq7bwq6l4y-python3.13-sagemaker-mlflow-0.1.1 \
  /nix/store/snv7vsmzrl18ag5cblwk2dak1wc3w9sl-python3.13-sagemaker-mlflow-0.1.1-dist \
  /nix/store/szh6cpcd4vw4mz72l3dynp3mw8cxcxkw-python3.13-shiny-1.5.0 \
  /nix/store/ra3rqdy5ga43ln5qz81zh77qydwjd10c-python3.13-shiny-1.5.0-dist \
  /nix/store/0yy0pyh1d3j01d9ksf5dkjaialvi51n1-python3.13-speechrecognition-3.14.3 \
  /nix/store/80gcq2g4pbvynmhy36mxm21d4q9pc8sz-python3.13-speechrecognition-3.14.3-dist \
  /nix/store/bxvf23hcpr6jjnjcwyaj7kni64winbj0-python3.13-tami4edgeapi-3.0 \
  /nix/store/dfs3cjh7wzmyi7q9d18fsjndh3jms08b-python3.13-tami4edgeapi-3.0-dist \
  /nix/store/2jq1nhl7y0zhr4yx5pknvsq4v31zrxcs-python3.13-torchrl-0.10.1 \
  /nix/store/bvp9as7skkaaryqznnxry0x0dkg11b0i-python3.13-torchrl-0.10.1-dist \
  /nix/store/jdnpgw9ndz416hd14092n8mm0xcmpc3r-python3.13-torchtune-0.6.1 \
  /nix/store/rp0gw45ccqkc4gamvmg6w7d29rlnmh4y-python3.13-torchtune-0.6.1-dist \
  /nix/store/6fqj1f5xrkl4g2l7gahqw2yr1rd46d8l-python3.13-uuid-utils-0.12.0 \
  /nix/store/n05byjqvmja7d5sg9fyvr5icd7snyynh-python3.13-uuid-utils-0.12.0-dist \
  /nix/store/k48zjbnx6s1l4d7yzgin82fkbpxd34mx-python3.13-vllm-0.11.2 \
  /nix/store/8a4gxfy3b20b7fbqa2g946qd8pmdg6a8-python3.13-vllm-0.11.2-dist \
  /nix/store/1h97icdvjwd2b4y23gbwxpdrrbc68dpm-seagoat-1.0.26 \
  /nix/store/9nw27i4mr30x93a2wrxf0dzrpsn1pg7a-seagoat-1.0.26-dist \
  /nix/store/j87k1a1ylirc0ihprmq2zqlplhll8c10-shell-gpt-1.4.5 \
  /nix/store/1scx36hxz7mhbvr2a5fz3bqha6mbjva6-shell-gpt-1.4.5-dist \
  /nix/store/nb4mf6p4rz6mvx0z927lbjr3zfgfdj3x-tftui-0.13.5 \
  /nix/store/ra2ykd6pi7kfzvn76098r1277q5lg8jb-tftui-0.13.5-dist \
  /nix/store/wl2fcq4yhan03rnxlar87ym0g0gznc9w-vectorcode-0.7.19 \
  /nix/store/dk2ykwlirsi9qyvdwlkh0jq5lapifwq5-vectorcode-0.7.19-dist \
  /nix/store/7frzqh8n3vvi5smilbc4lkfbzmbw9jg1-vimplugin-vectorcode.nvim-0.7.19 \
  /nix/store/jpmlvgq66xgk50m6j9rrwh507kq64x81-python3.12-vllm-0.11.2 \
  /nix/store/d9p04l5ijfmlpcri5nam9y4xf5q3dlmn-python3.12-vllm-0.11.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475972-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h6y95w63044vfcghdyqx8y51pb1ypqpr-aider-chat-0.86.1 \
  /nix/store/k3kisf71mpfsqlqd1xid4i7n5jr3nb1p-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/jz0ahf9ksvzbpb1kx8agnybazxhh3ibh-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/hwc9hpkna83z6kf94kn88d8cyf5lf3fp-aider-chat-bedrock-0.86.1 \
  /nix/store/dzhxk4qdglvf8zh099v4hkq17ydbpyfn-aider-chat-bedrock-0.86.1-dist \
  /nix/store/kmiwn68jfx346f8nqpzw8dnmbpbnm5p9-aider-chat-browser-0.86.1 \
  /nix/store/bjwykm5h43qgdy0kpb9ah1hrc8i23pgh-aider-chat-browser-0.86.1-dist \
  /nix/store/nf32pasxs5r7gjx8bma6jzkj2lmvpvvc-aider-chat-help-0.86.1 \
  /nix/store/gf5rfj3knn5h9cjd25zgizbrifv3kak4-aider-chat-help-0.86.1-dist \
  /nix/store/g87ia3r984gal7a53c1i45k6i921mh7m-aider-chat-playwright-0.86.1 \
  /nix/store/q3ax711cvsh5wnsj6viz9jdj9p5i33x4-aider-chat-playwright-0.86.1-dist \
  /nix/store/74kfg3cbcahgj0nkhbgf05562i25mz3h-aider-chat-0.86.1-dist \
  /nix/store/4y1i0j179ffmzh5kwz022dkm3vgxj1jy-python3.13-atopile-0.12.4 \
  /nix/store/6nwfzxvzg06vpga36mb9ij1jl44mnvls-python3.13-atopile-0.12.4-dist \
  /nix/store/mjl5iq9zdmnp9v881sijkm8qwm8h4p2f-python3.13-crewai-0.203.1 \
  /nix/store/s6bbfqmahqa0py0wnq844jrz7prlfw1j-python3.13-crewai-0.203.1-dist \
  /nix/store/3rsjhw8x44g24z84ch33arfnam6h29pw-gnome-frog-1.6.0 \
  /nix/store/zh0ib82vp1vn9diriiyia04fir7r3m71-gpt-cli-0.4.3 \
  /nix/store/kbly1m1pbhvn0rd8pqaf5dld9kfbs9g3-gpt-cli-0.4.3-dist \
  /nix/store/78a6pwa3x0xffc1bhr060ilxgv2pllsd-homeassistant-test-anthropic-2025.11.3 \
  /nix/store/25y8dpr92zblqnqsibhh028ws7hjfcyw-homeassistant-test-tami4-2025.11.3 \
  /nix/store/9h44vkg67ksscafbnyj3q9zha6lmpy1g-lacus-1.14.0 \
  /nix/store/ipw7q1rlq6b4r6kpi9qxjgzarw50dgr9-lacus-1.14.0-dist \
  /nix/store/m9b12xqxi1pzzaky1mm5xgja09wsgimm-python3.13-langgraph-cli-0.4.7 \
  /nix/store/1c71gv22kv8z75ymklzgmdz832c87501-python3.13-langgraph-cli-0.4.7-dist \
  /nix/store/sd5cpqx80a2hacs1s0s03nwc3as6dbim-mcp-nixos-1.0.3 \
  /nix/store/b3y1xkfg2cba3rx6k5ivqcvbxmrhwhr2-mcp-nixos-1.0.3-dist \
  /nix/store/552cg6yicv6g6j7lgl4zlrbgh8zafl4p-python3.13-mlflow-3.3.1 \
  /nix/store/ccni3flx2g289gwp7s9skpsaq660gsrv-python3.13-mlflow-3.3.1-dist \
  /nix/store/ps4w8rz0c2p10yy8wb530vnpdpxmjk8z-newelle-1.0.1 \
  /nix/store/p7lbvhkjcmwq9hwqj5rpl2rfjxjxy84p-python3.13-open-interpreter-0.4.2 \
  /nix/store/nsdjy5ph60dgi4avj48lm7kzc999khnh-python3.13-open-interpreter-0.4.2-dist \
  /nix/store/kgqlcw6svha0lm34i2pjg1pwaj9cv8k2-open-webui-0.6.38 \
  /nix/store/ibfai46xi27xn5c427vxp9fl5a9l5p8q-open-webui-0.6.38-dist \
  /nix/store/x4slk0vq5sc4kack2fx22x0djhd7qkzz-pentestgpt-unstable-2023-06-27 \
  /nix/store/yrl56mzygm2mzaak2pr96ppwn1snrl9l-pentestgpt-unstable-2023-06-27-dist \
  /nix/store/wcqgv4m2lrvbzs835bn6yj01894p7raj-python3.12-anthropic-0.75.0 \
  /nix/store/l31rgfn44s336nhvb4b9zx2b8clqqfm0-python3.12-anthropic-0.75.0-dist \
  /nix/store/bmzrq1j6i86bb3sks8nz818r6g2274iw-python3.12-chatlas-0.13.2 \
  /nix/store/2208d7k6x99jr698b5r4gq95ybx6mmrh-python3.12-chatlas-0.13.2-dist \
  /nix/store/g7w3b5m0xq8044qpd3ddwnjll7xpxpwr-python3.12-chromadb-1.3.5 \
  /nix/store/vyq78ghxwpkdcxzrfcykrj8ax4l6mlrk-python3.12-chromadb-1.3.5-dist \
  /nix/store/gx6d317sr4r7ww92l3qw5gv436gbw54z-python3.12-crewai-0.203.1 \
  /nix/store/dc0z84kiac122snqp3qsc9qi4zd95wrq-python3.12-crewai-0.203.1-dist \
  /nix/store/wm8yddp13676ny9p94mwylfq2kz466av-python3.12-databricks-sdk-0.67.0 \
  /nix/store/x46dvzbfxilhdjkxypkkqkv052rgpjlk-python3.12-databricks-sdk-0.67.0-dist \
  /nix/store/08r1fb8xxhhq3xiil1njwp4phhz4c888-python3.12-google-genai-1.54.0 \
  /nix/store/ip0702cvqrkxjb7l3d7brsdgfcds708v-python3.12-google-genai-1.54.0-dist \
  /nix/store/nn1pjb7qbb6frjkr0k7w27vhs66qnmvh-python3.12-great-tables-0.20.0 \
  /nix/store/2xk30sqlk8rqxp1idflrc4rlp53scl5z-python3.12-great-tables-0.20.0-dist \
  /nix/store/mh5d3lz073b3gxcyra4vw3z9vjbal706-python3.12-groq-1.0.0 \
  /nix/store/5lijaplkpzk42x6v2bhncnfml7gcc3fw-python3.12-groq-1.0.0-dist \
  /nix/store/i7163d6yqq08raa20qs8v0rs24cf53y2-python3.12-instructor-1.11.3 \
  /nix/store/nvys38gl9yn5wp0b9dlc8rrpbabrwjh3-python3.12-instructor-1.11.3-dist \
  /nix/store/jaywgl1azp251q2issjip03h7vxaxml0-python3.12-jupysql-0.11.1 \
  /nix/store/a80gkz058c44cqw744ii5a045gz2g78m-python3.12-jupysql-plugin-0.4.5 \
  /nix/store/2d7wcfgmvm06l39sibnr2jcmkvrc69p8-python3.12-jupysql-plugin-0.4.5-dist \
  /nix/store/5lvxjmgknqwjs0y4azvbf7l6k9bvasrd-python3.12-jupysql-0.11.1-dist \
  /nix/store/r8vj8shzbkkfdri2r20snfis7xs8x99n-python3.12-lacuscore-1.20.1 \
  /nix/store/69k5rn70pbb7v5vk6w84c79h6xkhrss5-python3.12-lacuscore-1.20.1-dist \
  /nix/store/n69y92hgmd3az83r1fzhrciqgcrb8a5w-python3.12-langchain-1.2.0 \
  /nix/store/w6r1mw5j7i2khmksqhpmaddrkp07jv14-python3.12-langchain-anthropic-1.3.0 \
  /nix/store/8x1cndzgkyrx4afyjxjvdjcdjkhciar2-python3.12-langchain-anthropic-1.3.0-dist \
  /nix/store/j6cczkipbarn3p5p00c9v7p73khhf1ix-python3.12-langchain-aws-1.1.1 \
  /nix/store/6l7lfcjr55w40wsvrmmg70gicy54v64p-python3.12-langchain-aws-1.1.1-dist \
  /nix/store/498vl1q53nm0w0vp1z8kkvpjr1cdv6c9-python3.12-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/kq29pq036zxl6cxlffmdlrmqq2qjbmnv-python3.12-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/k13lx2s2i95ibf8c5pz1ap6jazsbzs7m-python3.12-langchain-chroma-1.0.0 \
  /nix/store/na7mzy7fpd4qfsjwwpwcacsf3m3pxbsc-python3.12-langchain-chroma-1.0.0-dist \
  /nix/store/bpdd8hx7bb9aip357xqd5bdqq3w2v0g8-python3.12-langchain-classic-1.0.1 \
  /nix/store/iqgh8h1fjl2i6mwx3wfvasyb9jng6710-python3.12-langchain-classic-1.0.1-dist \
  /nix/store/3k3n37jc07kgixj6njm68xsbhm3z2g73-python3.12-langchain-community-0.4.1 \
  /nix/store/r5y1l0m4i5rw84zi9062k9q3m208ydaf-python3.12-langchain-community-0.4.1-dist \
  /nix/store/fsmlngzfhb77a6hj9l095l8n5aws8j1q-python3.12-langchain-core-1.2.5 \
  /nix/store/ghiaxsx26zj3b01gdwsqiczc5vlnmk23-python3.12-langchain-core-1.2.5-dist \
  /nix/store/dmm02c2xqqkiw1nn24qnyfgy7m1vlna8-python3.12-langchain-deepseek-1.0.1 \
  /nix/store/xzkcpvgwmdildk8zdgrxhkm61i72xr3i-python3.12-langchain-deepseek-1.0.1-dist \
  /nix/store/gp2nykvb5a7hvy4rwb7a3r86jsc381av-python3.12-langchain-experimental-0.4.0 \
  /nix/store/ly4dkjgl59m7k5jmvixnb684d8223w3a-python3.12-langchain-experimental-0.4.0-dist \
  /nix/store/j9k788dv59gyv208jg2hn79gm51xg2w3-python3.12-langchain-fireworks-1.1.0 \
  /nix/store/5xgiddmjlnq5f4kqr5x51qsb4gcpzn46-python3.12-langchain-fireworks-1.1.0-dist \
  /nix/store/idib4zh29klnccykzmli7rpc7s5fc88a-python3.12-langchain-google-genai-4.1.1 \
  /nix/store/0gv8jqfksfqywnqw0vpgw203maf4syph-python3.12-langchain-google-genai-4.1.1-dist \
  /nix/store/biwm92cdk8k3i7d9kydqlx4sj58rm5vn-python3.12-langchain-groq-1.1.1 \
  /nix/store/sjkg7w9i3kqkq7xj5rjvibzx2n7ls1v7-python3.12-langchain-groq-1.1.1-dist \
  /nix/store/c7yb6j38s3vis4zlhk3j4g5xzji3phhg-python3.12-langchain-huggingface-1.2.0 \
  /nix/store/pnvpfydwxkjmv2kb052fjnc3247l19gj-python3.12-langchain-huggingface-1.2.0-dist \
  /nix/store/kz3ch11wkfd84sbbn2wnfrlsw9100y8v-python3.12-langchain-mistralai-1.1.1 \
  /nix/store/wp7ikpz3r44428h87aijnb2bpcgc5ifr-python3.12-langchain-mistralai-1.1.1-dist \
  /nix/store/5chwpbvpadhbwh74jxvkfhij0lmfggii-python3.12-langchain-mongodb-0.8.0 \
  /nix/store/g1izsqhgc9b0ma88jiss6qq19y7as5wr-python3.12-langchain-mongodb-0.8.0-dist \
  /nix/store/0jxlw9vyxvw7mcbxcl4xxkcb0m9qa1cq-python3.12-langchain-ollama-1.0.0 \
  /nix/store/g6k4kjp6vgv2xcpda066fdc8zz6nz66c-python3.12-langchain-ollama-1.0.0-dist \
  /nix/store/5cs6ya9b4p16zipcyf2yxd2c983lkxjl-python3.12-langchain-openai-1.1.6 \
  /nix/store/10fjri4s3nyai1mhss9g3kp2ldkgh0qr-python3.12-langchain-openai-1.1.6-dist \
  /nix/store/vc3ipi8951vwdg1gxf7fhjj3mdwribga-python3.12-langchain-perplexity-1.0.0 \
  /nix/store/kzagr1lj0axmrdi5rd9gz6f3hrrmxh5q-python3.12-langchain-perplexity-1.0.0-dist \
  /nix/store/5cq6qp32fmjlkg8qpajh9sg7hyvi1zij-python3.12-langchain-tests-1.1.2 \
  /nix/store/rn5b4p1qnq8h2b159l1c2dk8fjx6gnzz-python3.12-langchain-tests-1.1.2-dist \
  /nix/store/ah4n2jawlw5mdsia3pkwy7167ix7z4a7-python3.12-langchain-text-splitters-1.1.0 \
  /nix/store/p3r3grnmdk6xwin66bpka4l4dwldnllc-python3.12-langchain-text-splitters-1.1.0-dist \
  /nix/store/dg2lrkxn9xvp3q0k1hvx2g3f7sbmb6j7-python3.12-langchain-xai-1.1.0 \
  /nix/store/sssvx87rj350667wyvq4lzq80jwypdr9-python3.12-langchain-xai-1.1.0-dist \
  /nix/store/lsmrxfzbsg8l5m1v1wyh30jmc21qmmmr-python3.12-langchain-1.2.0-dist \
  /nix/store/7l6rsii7gwlhzgswqvz10v4l8zmkb5lg-python3.12-langgraph-1.0.5 \
  /nix/store/bsx8p7wgjmxkhcv77p31vkvdb8jpyf5m-python3.12-langgraph-checkpoint-3.0.0 \
  /nix/store/q2kc867090icdn01dm35f37n99scjc4h-python3.12-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/r1bxxs7b4dpp8vpz6czii2xng1qkair6-python3.12-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/dbanlnfxb7n2fb0n0fl8rxc1lmqvndms-python3.12-langgraph-checkpoint-postgres-3.0.0 \
  /nix/store/xrvkvxlb8w3r0xsina1i7gnayjk0n64v-python3.12-langgraph-checkpoint-postgres-3.0.0-dist \
  /nix/store/k6xs2hvi8z2nilldirfwl96nc9nk5mad-python3.12-langgraph-checkpoint-sqlite-3.0.0 \
  /nix/store/07d35yx7lp4qafymcpwa0dig5ws7351h-python3.12-langgraph-checkpoint-sqlite-3.0.0-dist \
  /nix/store/qrj0cmjg3bh0bb1gc9mlwxdrhiwr36f7-python3.12-langgraph-checkpoint-3.0.0-dist \
  /nix/store/k8bmckpywy8wf92k4vdwr3hxncghm6km-python3.12-langgraph-cli-0.4.7 \
  /nix/store/1g98csgmqh6hnl6prvmk8dp669pqwfhh-python3.12-langgraph-cli-0.4.7-dist \
  /nix/store/2q1d0kcmigbvnmn5w8qsmmnc1p7w10j3-python3.12-langgraph-prebuilt-1.0.5 \
  /nix/store/7bflx8hyqw6wgn7zh6nma8f9za51s68y-python3.12-langgraph-prebuilt-1.0.5-dist \
  /nix/store/c51mzpw7if7k6pqxchnzs7c7611s72yw-python3.12-langgraph-runtime-inmem-0.18.0 \
  /nix/store/zn9kl0wbxmdvl40f1isw48h43x5ch2hv-python3.12-langgraph-runtime-inmem-0.18.0-dist \
  /nix/store/w4zab9kv6fnxfz6v2d391f31hf85y8a5-python3.12-langgraph-sdk-0.3.1 \
  /nix/store/2hhs2iwz3xdhdnsyh2a234j1224rnp2q-python3.12-langgraph-sdk-0.3.1-dist \
  /nix/store/9rkzwl6i6s4rff56wxi1wd2iz2lg01nm-python3.12-langgraph-store-mongodb-0.1.1 \
  /nix/store/r2jc3qvinq65kk306vklv4mggmnsmlzn-python3.12-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/8nibbg5wchnls2y4a855aaabsc6v2296-python3.12-langgraph-1.0.5-dist \
  /nix/store/n3lj0gvmr7ikj0y5wxcc7z934ha0jk75-python3.12-langsmith-0.4.41 \
  /nix/store/ia9czg26srqpb065x26c15nx8b1xi0yd-python3.12-langsmith-0.4.41-dist \
  /nix/store/zapx1h6j7in0cxmiw45vr0m7bdwbgwv6-python3.12-llama-index-0.14.8 \
  /nix/store/dcb39pna5mhiq09mp8jmp40kprwgqj5v-python3.12-llama-index-cli-0.5.3 \
  /nix/store/h75m3yn5sxw38b1rv9x2j02wwfq0zknw-python3.12-llama-index-cli-0.5.3-dist \
  /nix/store/plbr6lqiy8dbq3gn9mbxrbfm35fcpndm-python3.12-llama-index-vector-stores-chroma-0.5.3 \
  /nix/store/3ba133pxmplvqq00s0drsnkwdb5i7hjq-python3.12-llama-index-vector-stores-chroma-0.5.3-dist \
  /nix/store/kmp6420hzc8slxfmxkc281dsl99z02ll-python3.12-llama-index-0.14.8-dist \
  /nix/store/w8r9q2yfnmy7lf75svvzayjwlg1qfp6d-python3.12-llm-anthropic-0.20 \
  /nix/store/22m0xzxivh1fgp6rmr9463bz95xqn6m4-python3.12-llm-anthropic-0.20-dist \
  /nix/store/xvswrwvwxczaq60pcck94yb1kf8yqqz2-python3.12-llm-groq-0.9 \
  /nix/store/wqfm87d2mr8rpgjc35qlaiw2j6ixmpvr-python3.12-llm-groq-0.9-dist \
  /nix/store/zd6vm33ai6m0rmqmk5dzfsqhvyr2hbj9-python3.12-mlflow-3.3.1 \
  /nix/store/idmjx05x58c9k9m6dx0viz91dnpb7knd-python3.12-mlflow-3.3.1-dist \
  /nix/store/28lrik52vzc2y8j3g5v6m1qjs4p0dcny-python3.12-mmcv-2.2.0 \
  /nix/store/z6yqvqqazpkhwmik94pppa0j7m4pqkfd-python3.12-mmcv-2.2.0-dist \
  /nix/store/gh6v58pasckqakmlh0hw9gvhzml4iqfw-python3.12-mmengine-0.10.7 \
  /nix/store/z1920pj11j5c4i4fpahakkp6z23qx5j2-python3.12-mmengine-0.10.7-dist \
  /nix/store/2lvs67kg5djvk0i5nd90bp6fmng8bl7g-python3.12-open-interpreter-0.4.2 \
  /nix/store/vkpx20jdjqkmlg46wmax12qcs9j1fvrw-python3.12-open-interpreter-0.4.2-dist \
  /nix/store/wwbqdx4vfzcjcp954acarplj4d2x3scw-python3.12-outlines-1.2.3 \
  /nix/store/2idh7pwjgrq5syzpbb074k64y5cwd9l0-python3.12-outlines-1.2.3-dist \
  /nix/store/ca9qi6xgy5pk2by4x4w932xvvifwnbf6-python3.12-ploomber-core-0.2.27 \
  /nix/store/2966xdvjr7x2wbli9zbcqcjqvsscwpyk-python3.12-ploomber-core-0.2.27-dist \
  /nix/store/3mhry6fm7k9injchm4dqj7gcmfg99rcd-python3.12-ploomber-extension-0.1.1 \
  /nix/store/cxwvky73afs2y3ljxhgajz94yx3iw88m-python3.12-ploomber-extension-0.1.1-dist \
  /nix/store/0kv9d580bbbigd8j0nz2256bgjbr0wj5-python3.12-posthog-6.7.0 \
  /nix/store/q9abrgx7mk8byfhrlhgdly9mhwp1v1z6-python3.12-posthog-6.7.0-dist \
  /nix/store/dg0s6l3ad32ywxsb91dvxiba3ibzw5ff-python3.12-pymongo-search-utils-0.1.0 \
  /nix/store/1h055w1spaq1k88vqqbimjdy8013w1kh-python3.12-pymongo-search-utils-0.1.0-dist \
  /nix/store/m4bl1r0dl3p6yy4401zvnsazd53f58k8-python3.12-pypasser-0.0.5 \
  /nix/store/jwc5i1hywwvqlhjjnz62lmg64cn2nia6-python3.12-pypasser-0.0.5-dist \
  /nix/store/1zfja4mhbmynpld025ab0nf64gk75jil-python3.12-sagemaker-mlflow-0.1.1 \
  /nix/store/2mb7jch2jyjrpv1a107gyi72xbw4rfhy-python3.12-sagemaker-mlflow-0.1.1-dist \
  /nix/store/md79wpk1382yki473d2v2yi4x7qakvb9-python3.12-shiny-1.5.0 \
  /nix/store/pwcsdsmp4nwqx7pdhh926h8iz99d6lby-python3.12-shiny-1.5.0-dist \
  /nix/store/1hcd6821hlvl2bxw7bpr7sr907p4bn8r-python3.12-speechrecognition-3.14.3 \
  /nix/store/3f4whpxykf52snfnnc8hzq2zb2j8diqh-python3.12-speechrecognition-3.14.3-dist \
  /nix/store/k82gi9l764w5zzccjbj5vh1kf9nrb60c-python3.12-tami4edgeapi-3.0 \
  /nix/store/5878rsc8rmr1dagwjznqcxxfilsym596-python3.12-tami4edgeapi-3.0-dist \
  /nix/store/74qy6mk5kx5w0mwr4l1g8m8kn2a7nm77-python3.12-torchtune-0.6.1 \
  /nix/store/rnvh4bn7za1jqxyx5c73lj7rz8cv3had-python3.12-torchtune-0.6.1-dist \
  /nix/store/aalsv00na816hp983gqjgbjirb07lp7c-python3.12-uuid-utils-0.12.0 \
  /nix/store/hlxsnrw6b289mnmck4yagqj73xl34fpb-python3.12-uuid-utils-0.12.0-dist \
  /nix/store/dnrdq7f8kygvkmf7k8vcybvr009w7z1p-python3.13-anthropic-0.75.0 \
  /nix/store/07vm10ryj8yjcnh6sxn707vqsd8107hv-python3.13-anthropic-0.75.0-dist \
  /nix/store/n0f782wlm9kli8xq0v1i8mcanss0flpw-python3.13-chatlas-0.13.2 \
  /nix/store/lgd7ccl2bqglkc21awqr85pidc2kqy41-python3.13-chatlas-0.13.2-dist \
  /nix/store/3j4dz7pl8q570pp99dpj9p155h0ld7zs-python3.13-chromadb-1.3.5 \
  /nix/store/13hg95iw3fhmnzkxkdjr90p2g26bqiqn-python3.13-chromadb-1.3.5-dist \
  /nix/store/mnai7cmnsipvr0wry6qr2gxp08gpfd6m-python3.13-databricks-sdk-0.67.0 \
  /nix/store/7zm1dknxay0pfw3jbqsi41c0vc2cjm8m-python3.13-databricks-sdk-0.67.0-dist \
  /nix/store/5mdrsf4w6cinfyvyvs58mai7qq3gnq11-python3.13-google-genai-1.54.0 \
  /nix/store/sh05pmpfslkb91ksg6g1ij6dxxpjdzgz-python3.13-google-genai-1.54.0-dist \
  /nix/store/4p34j0xqlmk3k1wkini4ax0fkrai3j2h-python3.13-great-tables-0.20.0 \
  /nix/store/l79vm27979s7nn7f0g57qy45py0pp4a2-python3.13-great-tables-0.20.0-dist \
  /nix/store/7v3070qmzzx7cj89kcihc2jzfvb1fvcb-python3.13-groq-1.0.0 \
  /nix/store/3dh6y6bgcch0iappzd0wxvdm2d96d573-python3.13-groq-1.0.0-dist \
  /nix/store/0zqggv9b6yvmdcaxfgpy4ziyy56jyhcj-python3.13-instructor-1.11.3 \
  /nix/store/7mq0qcz2dcwkwrxbr3gsaps4vmx9ylm1-python3.13-instructor-1.11.3-dist \
  /nix/store/azrvr1jwxpjc0y1wsyjmszpqb4gh10bj-python3.13-jupysql-0.11.1 \
  /nix/store/i5s6lp5hsq5r16vyh97w91c4mbni3p71-python3.13-jupysql-plugin-0.4.5 \
  /nix/store/i33w5kjyzmc1nng8kxral1w8p1f54rmp-python3.13-jupysql-plugin-0.4.5-dist \
  /nix/store/v40hpznpp4r4jvxx9zf5njb8x43mfvjk-python3.13-jupysql-0.11.1-dist \
  /nix/store/myb27vifz1rszms6bvrfiphpd0zycr8q-python3.13-lacuscore-1.20.1 \
  /nix/store/82dpa65vskvjj5cax9ffynnrzcksmkpi-python3.13-lacuscore-1.20.1-dist \
  /nix/store/3dg7w9qq6y05lankkn3g4qn2141fw1py-python3.13-langchain-1.2.0 \
  /nix/store/fvsn63fmpll14hxhrjf7cjd761d5yhhd-python3.13-langchain-anthropic-1.3.0 \
  /nix/store/g465lk1g99sn12wi9lrcd4jrj81jw75n-python3.13-langchain-anthropic-1.3.0-dist \
  /nix/store/qf8bsxbbpa4ly3avgrx2isbxfdr8bplc-python3.13-langchain-aws-1.1.1 \
  /nix/store/hkb5f4aczxw4baq73xp4zyr1prm3w86f-python3.13-langchain-aws-1.1.1-dist \
  /nix/store/x6a4jncwvws9cgb83na7zda6z930i06z-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/5ayzfya3w5gmnrz0v0zh7rpqg5c93yw6-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/x6d6a3nxa58pgl9mj6qs47q0w97ic7xf-python3.13-langchain-chroma-1.0.0 \
  /nix/store/r0s6nnnff7xbwmpbs1zzjliwacnwb5jy-python3.13-langchain-chroma-1.0.0-dist \
  /nix/store/ypf8bzpi30fy0j0pl63snqi6y2cad1cq-python3.13-langchain-classic-1.0.1 \
  /nix/store/9ipj9whjr1v1rx58bxnw08lc2wz63b85-python3.13-langchain-classic-1.0.1-dist \
  /nix/store/2iiv9dxq6clzlba3qqxscncck0n432g0-python3.13-langchain-community-0.4.1 \
  /nix/store/dyxkq4s4n4b1r3q0q09g98hg95hylsyi-python3.13-langchain-community-0.4.1-dist \
  /nix/store/n0zr0swsiy9qad78r4n23bycap8mgsyi-python3.13-langchain-core-1.2.5 \
  /nix/store/ngwwhsnc83nvrjwmg78xz6hm14lpzhl1-python3.13-langchain-core-1.2.5-dist \
  /nix/store/qqrzblkgb2wx647p7xsv9naadsbh7mpf-python3.13-langchain-deepseek-1.0.1 \
  /nix/store/ijlq6ali9kw715psg9zqn4fxl3mvvg7l-python3.13-langchain-deepseek-1.0.1-dist \
  /nix/store/pvv51fllzqlp819pwxs7knk25wzcllij-python3.13-langchain-experimental-0.4.0 \
  /nix/store/j4knbhjd9fj4l71wkpn9knl9k7k790lh-python3.13-langchain-experimental-0.4.0-dist \
  /nix/store/fdiz8hbrw2d17ybrfb72zmb9fmazpdbn-python3.13-langchain-fireworks-1.1.0 \
  /nix/store/pq7lrxxp9kn11x2l3zyyjqqbcx1y6081-python3.13-langchain-fireworks-1.1.0-dist \
  /nix/store/dpwrcpqarkkvpr686glnirx0mcahnflb-python3.13-langchain-google-genai-4.1.1 \
  /nix/store/lrz3rjz1p4g366bvlr98ci33njpqm4n6-python3.13-langchain-google-genai-4.1.1-dist \
  /nix/store/7lx216d7g9k4lw5d6svj1yhjzg0d82aj-python3.13-langchain-groq-1.1.1 \
  /nix/store/m736crbflr5ns67df2wbia4vnmfcwxyy-python3.13-langchain-groq-1.1.1-dist \
  /nix/store/m812dyfgg1dggz0f86a870h0z0scsg9h-python3.13-langchain-huggingface-1.2.0 \
  /nix/store/0cpvxvh0q9pxp76xr2fv99sbmgriidjd-python3.13-langchain-huggingface-1.2.0-dist \
  /nix/store/9whrs89lqanzn73dz5ygzascv6lza2p0-python3.13-langchain-mistralai-1.1.1 \
  /nix/store/k6zy1hif81fwijj8i4w8lrlhz1jw4rqp-python3.13-langchain-mistralai-1.1.1-dist \
  /nix/store/k4wn8wirwqybxjf2dbisi4gr0xnvxjij-python3.13-langchain-mongodb-0.8.0 \
  /nix/store/3x7b10xwdri3zvd31rwl9gf7klfvdpy2-python3.13-langchain-mongodb-0.8.0-dist \
  /nix/store/85ly4bg09f0192kkll40vxy5haadrhzv-python3.13-langchain-ollama-1.0.0 \
  /nix/store/0d22vqgwmr0476ffcv3s7ldskphb34k1-python3.13-langchain-ollama-1.0.0-dist \
  /nix/store/pnallnfvqfprnjikjj9zch2q7slhid3f-python3.13-langchain-openai-1.1.6 \
  /nix/store/jkj2r206j4b6xgijyjai5rivq2xjrq3p-python3.13-langchain-openai-1.1.6-dist \
  /nix/store/08ix8xx7101pvp4l29jl3kqxjhcjczcs-python3.13-langchain-perplexity-1.0.0 \
  /nix/store/phwlxh0isqwg70iygr27vh0nslwsk92n-python3.13-langchain-perplexity-1.0.0-dist \
  /nix/store/93ygkh5na9xp5pj3whm9iip9jmb1id55-python3.13-langchain-tests-1.1.2 \
  /nix/store/1bc3l2mhm7sxmh9mrvzr2xv623szvc9l-python3.13-langchain-tests-1.1.2-dist \
  /nix/store/8qjw6ad2xqfnbl9yn1y26gcpgxksdbk5-python3.13-langchain-text-splitters-1.1.0 \
  /nix/store/8xyx9ywda11mcl0cq43dm3zv8kb2slnn-python3.13-langchain-text-splitters-1.1.0-dist \
  /nix/store/5aj2flmx1ymsm6x3kzb4giqrvjpbva94-python3.13-langchain-xai-1.1.0 \
  /nix/store/rg7r47kixkflm004w1qgsyw2v3fgvxix-python3.13-langchain-xai-1.1.0-dist \
  /nix/store/775ry9h7sikykqyjsfyw6bxpv7gpqvsv-python3.13-langchain-1.2.0-dist \
  /nix/store/n02dych5cawpzxbcxz020aa8clxxr3z9-python3.13-langgraph-1.0.5 \
  /nix/store/i3aridpm3rf95pya5m74jw001pbhwhz3-python3.13-langgraph-checkpoint-3.0.0 \
  /nix/store/z210rpb678acrp1pjyr170qhvwa3568d-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/rjg6736zmq65kq0550vfmr6nqaz3ash4-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/91f3fqj4qahb735hyminrpv348qwmhdk-python3.13-langgraph-checkpoint-postgres-3.0.0 \
  /nix/store/g6f7j3z2vxsx0bn72vy12xk4ymw5q19w-python3.13-langgraph-checkpoint-postgres-3.0.0-dist \
  /nix/store/wnzfqvmad0fkvqxwaax9815vc4na03j2-python3.13-langgraph-checkpoint-sqlite-3.0.0 \
  /nix/store/hh0pc0b809wzlgv21liq4392cq2jvyfz-python3.13-langgraph-checkpoint-sqlite-3.0.0-dist \
  /nix/store/wl87f669ngd7m0b249dp96yrnanzmgwv-python3.13-langgraph-checkpoint-3.0.0-dist \
  /nix/store/7nc34qk5kbgqbym8ky39rmbil4ql9akn-python3.13-langgraph-prebuilt-1.0.5 \
  /nix/store/n53l3mp33658jyj2i7l8nwk2vwzfq5ls-python3.13-langgraph-prebuilt-1.0.5-dist \
  /nix/store/lnn9l9v0f8kxhb9x2pr55hchhgzy1jd8-python3.13-langgraph-runtime-inmem-0.18.0 \
  /nix/store/d3svmahzlc9kz3h11wjvlycp5xqhjpcy-python3.13-langgraph-runtime-inmem-0.18.0-dist \
  /nix/store/m9fbq10q54wvcaqrxnxxp2xij3yv1r32-python3.13-langgraph-sdk-0.3.1 \
  /nix/store/w7rzsrn1yl6s3fnifdwm9bwsjn3bpbv7-python3.13-langgraph-sdk-0.3.1-dist \
  /nix/store/ly64qmzvnjd4pbjza5bnmrr2whs5q570-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/1xrwfrqhb9vbs9dzwv19v8kk94lrpn52-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/7c5yqyrmgrl7dy5a68daxyawj1wkhhmq-python3.13-langgraph-1.0.5-dist \
  /nix/store/rxcs0lzs2gnz0nkrjqfqz1v11kkp4hsi-python3.13-langsmith-0.4.41 \
  /nix/store/617qlfh0md8y60kkydpbxjbmar37f09w-python3.13-langsmith-0.4.41-dist \
  /nix/store/d8nx5vb7qg760hsq88sijrfpfzb6bihc-python3.13-llama-index-0.14.8 \
  /nix/store/lf1agw9psgardjvs9p636j336f63w37q-python3.13-llama-index-cli-0.5.3 \
  /nix/store/gk4sf7niwq756vinji6vjm4glwqfyaiz-python3.13-llama-index-cli-0.5.3-dist \
  /nix/store/l8ld8vnkh6ahz8lfjaw2dbl9v5nb2v9l-python3.13-llama-index-vector-stores-chroma-0.5.3 \
  /nix/store/07zdhaxlf6jkgf5szc0h3nhjrv4rjqyx-python3.13-llama-index-vector-stores-chroma-0.5.3-dist \
  /nix/store/m9ndla0d974spk3kwj5ka6hqw4cc8ba9-python3.13-llama-index-0.14.8-dist \
  /nix/store/fpskgrhgg4g6gs7nq4sb3k9dmi0db5rx-python3.13-llm-anthropic-0.20 \
  /nix/store/k61cxf2xv6mjkfhk3i7fwsyllxrqi1i0-python3.13-llm-anthropic-0.20-dist \
  /nix/store/pby6imrby4w42lz011y9zq6zc1499in8-python3.13-llm-groq-0.9 \
  /nix/store/yd85l1hvnfj9rs1dwymw37931lsph1bw-python3.13-llm-groq-0.9-dist \
  /nix/store/iipyn2qd05pfp92w69j5da6d1kym57v3-python3.13-mlflow-3.3.1 \
  /nix/store/l0fdx1v497y67b26khf35kricdz2sfqv-python3.13-mlflow-3.3.1-dist \
  /nix/store/7z947wdp6y06vws8gylqd97rirphxpih-python3.13-mmcv-2.2.0 \
  /nix/store/57zs6alwv2c7bbf5ydwmpd8w6i5nzdan-python3.13-mmcv-2.2.0-dist \
  /nix/store/7k19ici3w9lx5zg9qvn9f391r3nifwh8-python3.13-mmengine-0.10.7 \
  /nix/store/mgs118hjc9rvgr3b363135nlqxslxx4z-python3.13-mmengine-0.10.7-dist \
  /nix/store/v50bgsldx7j5vkkpr4y4d2hwwi73d6jv-python3.13-outlines-1.2.3 \
  /nix/store/nvqj8rg98ajjl6585gsgxx9hhfdx0hah-python3.13-outlines-1.2.3-dist \
  /nix/store/2hjkvahxp2vk5c9q9swhkn1waba0s2q5-python3.13-ploomber-core-0.2.27 \
  /nix/store/mzvk940mnmn8i2fkn899iawp3smkgrng-python3.13-ploomber-core-0.2.27-dist \
  /nix/store/0dmwy8jcwy0bkpv4inm2xk7jlicgwysg-python3.13-ploomber-extension-0.1.1 \
  /nix/store/03aax3cfah8dndvl5si6zfw4jql9vr5k-python3.13-ploomber-extension-0.1.1-dist \
  /nix/store/9xjpzg2czlfgsz73ccszj5pxarq9pbc4-python3.13-posthog-6.7.0 \
  /nix/store/9whxs55nbwfrcilkkbzhnxn0kv1nna2j-python3.13-posthog-6.7.0-dist \
  /nix/store/y5nigvps33wdl35rdmalq7qc534zckfz-python3.13-pymongo-search-utils-0.1.0 \
  /nix/store/2p7c3h1zwj364phgr75ihdnkvrl5q8ph-python3.13-pymongo-search-utils-0.1.0-dist \
  /nix/store/d88mgznrrq2pq03sjbiqaw2br1banmgb-python3.13-pypasser-0.0.5 \
  /nix/store/hif2y57d9k0cz4ham5s3klwa21dhz48f-python3.13-pypasser-0.0.5-dist \
  /nix/store/j8yd2cfksnlmajljjlzf55rwddx31pbx-python3.13-sagemaker-mlflow-0.1.1 \
  /nix/store/hh4r8x21phwyh76fh5n6h473bqdw3vd4-python3.13-sagemaker-mlflow-0.1.1-dist \
  /nix/store/m0qmq1q2j9amrf8zfp9hvffxprfy08d2-python3.13-shiny-1.5.0 \
  /nix/store/bb2rxsk06jbs1hwy2d4bq67dq2faf0lv-python3.13-shiny-1.5.0-dist \
  /nix/store/161jsvzbrsg5x2a04l6xxcvx0zl8lfxn-python3.13-speechrecognition-3.14.3 \
  /nix/store/7y1fz8ldndq9f1h9wf46iivg7mcyyvi7-python3.13-speechrecognition-3.14.3-dist \
  /nix/store/g5ywsfwwj2sac7q6384prmyv6qsahbsr-python3.13-tami4edgeapi-3.0 \
  /nix/store/scxlh2689r27f6hm7qbzz0iib1d4nhwd-python3.13-tami4edgeapi-3.0-dist \
  /nix/store/l8qmj1r0x0hj0j5vw47ycbsk6xp6v7gc-python3.13-torchtune-0.6.1 \
  /nix/store/4j8p7vrxk3mjnclhgqplz1ar0a52dpjv-python3.13-torchtune-0.6.1-dist \
  /nix/store/c5a92ir4s7m33zmq9p5wqr1w3dxfypgq-python3.13-uuid-utils-0.12.0 \
  /nix/store/n88p75khywgdpigicwz5vdfbsham49my-python3.13-uuid-utils-0.12.0-dist \
  /nix/store/lq46hbi4i1f4pq9cv21byrp0x4fp5jry-seagoat-1.0.26 \
  /nix/store/9szbjq6rz1c4w7vqsrh0axvi4pj6vh75-seagoat-1.0.26-dist \
  /nix/store/lg6bvihmbinhvkbg79066rks31ahazr9-shell-gpt-1.4.5 \
  /nix/store/qi2bqw1wdyyxyy1anym975q1ijvhpkb4-shell-gpt-1.4.5-dist \
  /nix/store/pdbbnp6w5q993nshjcxg5bp9s60vx4sv-tftui-0.13.5 \
  /nix/store/5r72xb88jn2i9l8xyd8f8n610p10xxr5-tftui-0.13.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475972-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mzwsj0a2g3qlyaias0k1izyz5l201ja7-aider-chat-0.86.1 \
  /nix/store/fy449p88drwabbr78fqbk3xifyknvdxm-aider-chat-bedrock-0.86.1 \
  /nix/store/hxv1alpmvjvfj4wq83chs3vp0fsg9s0y-aider-chat-bedrock-0.86.1-dist \
  /nix/store/sz8b9zs82sd9xm26dwkrza4y9fnqhpf8-aider-chat-playwright-0.86.1 \
  /nix/store/9dwhgnyc0svh2vjs3zbr4adkkgi1d4sb-aider-chat-playwright-0.86.1-dist \
  /nix/store/c4j0xqbfyzpldbca34cpkbhhvhpvz3nw-aider-chat-0.86.1-dist \
  /nix/store/n5mnxqv4vyv97ql2w1g6v8aw0x79sjfc-gpt-cli-0.4.3 \
  /nix/store/gk9b1iqyhnj8rzz7l047wpqdp8190q1a-gpt-cli-0.4.3-dist \
  /nix/store/lml1xs9zqzmrrak0f3z59s8wjfp9x8ys-lacus-1.14.0 \
  /nix/store/hvh2pydnawiz3ra7pz8brxqw1lfiplvy-lacus-1.14.0-dist \
  /nix/store/bsdimqm8394n7d8r4160k2d9hwwirjb5-python3.13-langgraph-cli-0.4.7 \
  /nix/store/3c61dkxbkfgjxxsi88k1iivs0incrnxn-python3.13-langgraph-cli-0.4.7-dist \
  /nix/store/jf3k56r8v5bbk6gz3jjy22kfd3dyc0gm-mcp-nixos-1.0.3 \
  /nix/store/hwr7x4fn8qx01wgy42zbp8m1lzchly2v-mcp-nixos-1.0.3-dist \
  /nix/store/lck2lri3f4a807hkzyfv73jcnjnw20cz-python3.13-mlflow-3.3.1 \
  /nix/store/v55pba39jy7sjrvic6flb7ka3m4f5y9d-python3.13-mlflow-3.3.1-dist \
  /nix/store/nqw66ichhd2b9l9gwy2k27q9bpvyk3cz-pentestgpt-unstable-2023-06-27 \
  /nix/store/hxsvhvpvszy8amd29gy89qagljkcg06l-pentestgpt-unstable-2023-06-27-dist \
  /nix/store/70bj6x0bndqis17wl3cag96lg35kbf8g-python3.12-anthropic-0.75.0 \
  /nix/store/dfisy672hds8nyw6j3143gqm1ypxzvpk-python3.12-anthropic-0.75.0-dist \
  /nix/store/j3k49zm348r403vhigkz52ln3fdqz6hp-python3.12-chromadb-1.3.5 \
  /nix/store/cx0flm2a9lvbms8y1y9nyhrklibf6cfb-python3.12-chromadb-1.3.5-dist \
  /nix/store/1spvpkfzvdd3kx0v0645mrx2h47pcvsr-python3.12-databricks-sdk-0.67.0 \
  /nix/store/a4hj50n5mgjksha7qm2c68ba9xhakm84-python3.12-databricks-sdk-0.67.0-dist \
  /nix/store/f9wfps5hij29h395dsbaz30c40zgd10b-python3.12-google-genai-1.54.0 \
  /nix/store/qj2lhswg35fla8bl2h5iavzipf2izd7w-python3.12-google-genai-1.54.0-dist \
  /nix/store/164zwv66lz7z9038d4qwl28s0dzxdq71-python3.12-groq-1.0.0 \
  /nix/store/4xqgz4z5km1vx8qgv88zb5wnk90i9wqd-python3.12-groq-1.0.0-dist \
  /nix/store/8wfw3jq6rqzzfrlvlix8mhrpz95rqmdv-python3.12-instructor-1.11.3 \
  /nix/store/kdc0f8l9gvdgv37lwfzqscfqh1p1v72f-python3.12-instructor-1.11.3-dist \
  /nix/store/dkik7crvbp8i14prvr20n2j8vfswvm54-python3.12-jupysql-0.11.1 \
  /nix/store/lwl726m8cgirwsdqlmjplqlrz8lhq6br-python3.12-jupysql-plugin-0.4.5 \
  /nix/store/4hxdvway756a3y9xbxa5c3l05am15qrf-python3.12-jupysql-plugin-0.4.5-dist \
  /nix/store/s3ri8pcy00a2zgig4256l0rrwhh1pcbk-python3.12-jupysql-0.11.1-dist \
  /nix/store/4vd0a8sqhfpn7iy7x15phz6xjwgi5pqk-python3.12-lacuscore-1.20.1 \
  /nix/store/47blpwr6sqvn82nzizydbay47afw9f1y-python3.12-lacuscore-1.20.1-dist \
  /nix/store/f76s0qaizgwna9c2fvlpp0w1yx77dlvp-python3.12-langchain-1.2.0 \
  /nix/store/qm0bklaraj50ymkqd321n8nc7d390by6-python3.12-langchain-anthropic-1.3.0 \
  /nix/store/zcrqbvgjwskwmjjgsbmvbc04fph0l34f-python3.12-langchain-anthropic-1.3.0-dist \
  /nix/store/lyi1lfwh28l0nc5j2aifbrhrp9vy9n5i-python3.12-langchain-aws-1.1.1 \
  /nix/store/2kng9svxlqb4khgfckdmvr8sn9qd1ygc-python3.12-langchain-aws-1.1.1-dist \
  /nix/store/wbl7rn5x1qxlfw4lxymgnlk0x418i3d3-python3.12-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/v5ncyz2zigi4wh6ri9l8sdcs9vn1jxp0-python3.12-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/qgd57rgck71a7zvpyh5a91x49vahxbvd-python3.12-langchain-chroma-1.0.0 \
  /nix/store/bbxzg67cmvx4zciaa3d2d0c5fxv37dgw-python3.12-langchain-chroma-1.0.0-dist \
  /nix/store/91aipg66znfij3s4l31pqcz9w8jxa479-python3.12-langchain-classic-1.0.1 \
  /nix/store/rs7nfas2aphpfc2abyqchpil3q6z51bn-python3.12-langchain-classic-1.0.1-dist \
  /nix/store/4f8i7wn5z7wzpail9cjqpishlr29pw8l-python3.12-langchain-community-0.4.1 \
  /nix/store/jlkczkkb871vg0mwcmxjalfafaavdws8-python3.12-langchain-community-0.4.1-dist \
  /nix/store/z4h51j71ms3j8wfwh42aspa2i398a52p-python3.12-langchain-core-1.2.5 \
  /nix/store/746wbrpyvca3fp0gi0nwjws1kizm7imw-python3.12-langchain-core-1.2.5-dist \
  /nix/store/hxda28965ifpkyr75gdk1f7nqmq0lcld-python3.12-langchain-deepseek-1.0.1 \
  /nix/store/z6fjpp7nz3zdqrgyfjhin6gpsnwnpcqn-python3.12-langchain-deepseek-1.0.1-dist \
  /nix/store/nra42hd3ydlxd18l5mxi07y54xa24nzl-python3.12-langchain-experimental-0.4.0 \
  /nix/store/qbbjraixmprphkwf6lzzbf5218ynjasx-python3.12-langchain-experimental-0.4.0-dist \
  /nix/store/jln0s5k3p45m662cfqq5l874a0bgd2x8-python3.12-langchain-fireworks-1.1.0 \
  /nix/store/vry6kdvdqzvpzf72ry70gsprxaydhvri-python3.12-langchain-fireworks-1.1.0-dist \
  /nix/store/6zdb3f16r2ibrnyfm0496a0ri0q99lls-python3.12-langchain-google-genai-4.1.1 \
  /nix/store/w3ggjh4aplxp34cccdv49b4ni9vpc2h9-python3.12-langchain-google-genai-4.1.1-dist \
  /nix/store/vll9h2k1w2ns22zgyql7ylky1bsxr3p6-python3.12-langchain-groq-1.1.1 \
  /nix/store/383f0ml8q4ph4171nm2z43640m2rmncx-python3.12-langchain-groq-1.1.1-dist \
  /nix/store/ckhz6h99s3vx7kq8cph8k8xqrb93lm4v-python3.12-langchain-huggingface-1.2.0 \
  /nix/store/zgvyil5hi45pdzi179p1426zda5nvngg-python3.12-langchain-huggingface-1.2.0-dist \
  /nix/store/37cvbfwhnq46cm38c1mkjn4dpmjx8zsz-python3.12-langchain-mistralai-1.1.1 \
  /nix/store/qxxnrvp9klfr2ciz5psdwd65x6g3qfw4-python3.12-langchain-mistralai-1.1.1-dist \
  /nix/store/zy6yx3904i9rxfaiz5c4fq0k28r92ic5-python3.12-langchain-mongodb-0.8.0 \
  /nix/store/ms704czwvzfsc8809difx0aqrrg80anp-python3.12-langchain-mongodb-0.8.0-dist \
  /nix/store/q1p2890bcibf3siapqq52xi7k8cjx6r3-python3.12-langchain-ollama-1.0.0 \
  /nix/store/vmg716h23yjz2ph371mdba1fg7ngyp6l-python3.12-langchain-ollama-1.0.0-dist \
  /nix/store/hrpahzkh57lyx9y7zk48b28m8bli25z2-python3.12-langchain-openai-1.1.6 \
  /nix/store/k5nijdl8i1qdv2xx551l6nzb42yadq1q-python3.12-langchain-openai-1.1.6-dist \
  /nix/store/149ms8dbsx12qcmjgj24j0pn79lki5mm-python3.12-langchain-perplexity-1.0.0 \
  /nix/store/4nz751sw9lv76q11wcngajrpnhz0nna5-python3.12-langchain-perplexity-1.0.0-dist \
  /nix/store/4bynnh8a5wmri7il6fdilikfildnik41-python3.12-langchain-tests-1.1.2 \
  /nix/store/p4jhy9h1akdjx70alpk8gmif4frydd3v-python3.12-langchain-tests-1.1.2-dist \
  /nix/store/qgwd0715w906wv76ckwyri5m0v6vvyar-python3.12-langchain-text-splitters-1.1.0 \
  /nix/store/yy5x2r2wdmamchagp90k6qfgy9f6rl8l-python3.12-langchain-text-splitters-1.1.0-dist \
  /nix/store/9i713pgin5gbnxbxk1x2ljafw3dgf5p3-python3.12-langchain-xai-1.1.0 \
  /nix/store/cy9p9f4yqicg6rfa76gmgr4j6g0a297q-python3.12-langchain-xai-1.1.0-dist \
  /nix/store/2xck1x05z6kmyn9zl6r86wx6rsn15q6n-python3.12-langchain-1.2.0-dist \
  /nix/store/n56wkb5b5wbwd43v3fdvla6zcj1dzf8w-python3.12-langgraph-1.0.5 \
  /nix/store/mzpqssmgmg6gxi3pyql3z626l0byalq7-python3.12-langgraph-checkpoint-3.0.0 \
  /nix/store/zfixsy6c3113f098af1nywja4dipw8vx-python3.12-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/cfw5sl58xkxbd2m91nhxhf0s8z487lf0-python3.12-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/i8n6yz974ykrqjrwhc27acnv2hfccxm5-python3.12-langgraph-checkpoint-postgres-3.0.0 \
  /nix/store/7v78cqrsmanfmkj31cv6qqrccprj4fav-python3.12-langgraph-checkpoint-postgres-3.0.0-dist \
  /nix/store/l56yhyzv20gwgrf1wip6lqkr5bchpc35-python3.12-langgraph-checkpoint-sqlite-3.0.0 \
  /nix/store/y61z3inpgywinvicnkk04nff0ja94q2h-python3.12-langgraph-checkpoint-sqlite-3.0.0-dist \
  /nix/store/pvqsm4xw856ixifs85vj27rk5h6mfm9c-python3.12-langgraph-checkpoint-3.0.0-dist \
  /nix/store/mdbk3yw1mcligvsz83ml5hra6n3waz7l-python3.12-langgraph-cli-0.4.7 \
  /nix/store/lwalbbpx9i1w3pcb8k6dqrki5pxzylw2-python3.12-langgraph-cli-0.4.7-dist \
  /nix/store/a038xprbpixqcp3w75h9qd8l24jllcsg-python3.12-langgraph-prebuilt-1.0.5 \
  /nix/store/izv6jlaklskxakxmp5hyscf64v7lmf4x-python3.12-langgraph-prebuilt-1.0.5-dist \
  /nix/store/dzvp8v4zx6wbb52cray2nqbn45vvl62j-python3.12-langgraph-runtime-inmem-0.18.0 \
  /nix/store/q9x61yd6zdnlgllhpllww824w9ybwmsb-python3.12-langgraph-runtime-inmem-0.18.0-dist \
  /nix/store/9yz4a4mbr2y9gqkz6ljcnxvg3kqdimss-python3.12-langgraph-sdk-0.3.1 \
  /nix/store/2r3gz62pk84fs9wjkc4hkjm1qi6dh9ha-python3.12-langgraph-sdk-0.3.1-dist \
  /nix/store/999rfwi4bkcixkbcrcwyxf8fdmmnkg63-python3.12-langgraph-store-mongodb-0.1.1 \
  /nix/store/m8681dnzwry8349vnwqch46jk7j0k93w-python3.12-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/fyrhzxd9jlwdf1mv4ka79d38cindvc0b-python3.12-langgraph-1.0.5-dist \
  /nix/store/3f1m276l0r33yr9lr4xqpl7bq6g41ns7-python3.12-langsmith-0.4.41 \
  /nix/store/9ywslas7pqmni6xwhs8zbh53gbxq7z1m-python3.12-langsmith-0.4.41-dist \
  /nix/store/i2fx7jrrvnr9vcwyy9a6lsi9p5py0dcb-python3.12-llm-anthropic-0.20 \
  /nix/store/4d01h59d08klfbi16nir7vmkgldi7mmw-python3.12-llm-anthropic-0.20-dist \
  /nix/store/66rfr68qlk334id9mbgckpkhzhllibsv-python3.12-llm-groq-0.9 \
  /nix/store/mgc4zcmi4941lfcl7ibkgcdcb4m899x1-python3.12-llm-groq-0.9-dist \
  /nix/store/3lxzl8i0la3wsmhg9ivzxpk09yxhhpsp-python3.12-markitdown-0.1.3 \
  /nix/store/zcpqrmrs9fvdm52p23jzcii5mmxhzvby-python3.12-markitdown-0.1.3-dist \
  /nix/store/nvp29lfraw4gcpy7yhxpr1p90z8xvkdk-python3.12-mlflow-3.3.1 \
  /nix/store/g6xbqd2grfw5xq21y8wpbb944whz29z7-python3.12-mlflow-3.3.1-dist \
  /nix/store/xrq21fa5p0l9s2ic1nry5679d92myv6r-python3.12-mmcv-2.2.0 \
  /nix/store/drd48myyqyg38dihyw0v9646id42n053-python3.12-mmcv-2.2.0-dist \
  /nix/store/bd4yi86rx046avif0lmiry6y8gjmab4r-python3.12-mmengine-0.10.7 \
  /nix/store/2ahmc09rsgxq1d8bl8ygi4773ryyxz5f-python3.12-mmengine-0.10.7-dist \
  /nix/store/ai3q6qvcb8j8wgkgwd51d413a65lksrj-python3.12-outlines-1.2.3 \
  /nix/store/s5a7r2fgsyidw06bp8zlcg25c56bn2z3-python3.12-outlines-1.2.3-dist \
  /nix/store/b815flj7fr9vdawgvj0h8sgl12nyglp4-python3.12-ploomber-core-0.2.27 \
  /nix/store/m83mx7nsq4qfvkzffdc1adlr74rafrih-python3.12-ploomber-core-0.2.27-dist \
  /nix/store/6d1lv2gxxgkhmmvmkkfl91q6gj5lzbvq-python3.12-ploomber-extension-0.1.1 \
  /nix/store/fyybrc8cnmqa9bqkjypa9rirjmgn8899-python3.12-ploomber-extension-0.1.1-dist \
  /nix/store/ly7r2a8mmv806yaj7idjz36hlwvb5gdi-python3.12-posthog-6.7.0 \
  /nix/store/hvp0vlqi1wxgb8pyaqgia4zmrkign0zp-python3.12-posthog-6.7.0-dist \
  /nix/store/ggi523h3r4m2bnkmyj316yqjd112nfqw-python3.12-pymongo-search-utils-0.1.0 \
  /nix/store/9357vx1p3j6y97anxp0wmwwy6z0jb2ky-python3.12-pymongo-search-utils-0.1.0-dist \
  /nix/store/jq4h3sffc4x64l43966c6r9rydfgvh8x-python3.12-pypasser-0.0.5 \
  /nix/store/i83q3pm75b97r9q31shkwx7lk05w8l32-python3.12-pypasser-0.0.5-dist \
  /nix/store/ac98bpx0ifbj26iv1anz3nfhs4fz3h1j-python3.12-sagemaker-mlflow-0.1.1 \
  /nix/store/kc77ixk2a8jlsv0hxc28qb9r5pmabzl1-python3.12-sagemaker-mlflow-0.1.1-dist \
  /nix/store/rq1ah6sn5d3fc1y82qxpjdfqggj8lbqp-python3.12-speechrecognition-3.14.3 \
  /nix/store/hhkbaczscmj9n1vbzc19iqm24f7gn1pp-python3.12-speechrecognition-3.14.3-dist \
  /nix/store/f91zi4k4fl3d16xbs68513n28xvzmga0-python3.12-tami4edgeapi-3.0 \
  /nix/store/9scwca77npij5cp0pjl8pv02hsx2rwip-python3.12-tami4edgeapi-3.0-dist \
  /nix/store/6dkn0rwcva05jrdmx09qr4jbsv953ibs-python3.12-uuid-utils-0.12.0 \
  /nix/store/jn1r99p3ijx241faap7lln0q2h47i4rx-python3.12-uuid-utils-0.12.0-dist \
  /nix/store/5bijljzir1fycns013id0nis50v5a4jy-python3.13-anthropic-0.75.0 \
  /nix/store/0hi89jp375pmqw91z711rg0q7ra7i9fv-python3.13-anthropic-0.75.0-dist \
  /nix/store/pclxyc3pvgm8707hf9pnkl37h342cs0k-python3.13-chromadb-1.3.5 \
  /nix/store/pzbxd73kyqszv3i3mlswc2djs4irbcl3-python3.13-chromadb-1.3.5-dist \
  /nix/store/x6rximw1hsql2v6hv00lynwyhc42q50l-python3.13-databricks-sdk-0.67.0 \
  /nix/store/iz0733apmil2ydpdzhwpj10wpy1nca9y-python3.13-databricks-sdk-0.67.0-dist \
  /nix/store/lg7bxsqf9bm2c026c54jhw4ay20s0656-python3.13-google-genai-1.54.0 \
  /nix/store/gj9rymjhhh3h5yird82k4pbqg9wfp90k-python3.13-google-genai-1.54.0-dist \
  /nix/store/g924n2z944nw67l491r6l1v8wf150qyd-python3.13-great-tables-0.20.0 \
  /nix/store/yrnlzvphkvwhdxsvvhbb2fx9km5ab4si-python3.13-great-tables-0.20.0-dist \
  /nix/store/mvlj1lrpfgj1pz4sdp1gqi0y4r9h7aq4-python3.13-groq-1.0.0 \
  /nix/store/xc1pazz8a87x3a09w7g0p7ndsfwpnkl3-python3.13-groq-1.0.0-dist \
  /nix/store/mzhjd6fbbs724j2vc3qijj3cvvxkdvlp-python3.13-instructor-1.11.3 \
  /nix/store/1pfv0087rfs636bqq1gs8mqyhgpf06f2-python3.13-instructor-1.11.3-dist \
  /nix/store/2irsiqgx6dyjxnnchcxighyp4cbbhd93-python3.13-jupysql-0.11.1 \
  /nix/store/yf7pvimg0f124fzicgvlrzx0sh5daz8p-python3.13-jupysql-plugin-0.4.5 \
  /nix/store/qi1criraqnzlzajczbm9jl1w2hciz0wv-python3.13-jupysql-plugin-0.4.5-dist \
  /nix/store/7hk2qrq24w4aj1ycx5p9p56cjxnsb4r6-python3.13-jupysql-0.11.1-dist \
  /nix/store/wsswg9d50q2081jx0z8vkh483mr1sggf-python3.13-lacuscore-1.20.1 \
  /nix/store/j1nnhc6gppijrh2qg1ypr3qlznz83b2k-python3.13-lacuscore-1.20.1-dist \
  /nix/store/vqvjgjd2xsajc7rf3asg6g2x8rvm46n7-python3.13-langchain-1.2.0 \
  /nix/store/8fpkb6h6viv9vhq32warxlvkl2lfipci-python3.13-langchain-anthropic-1.3.0 \
  /nix/store/pwbyb8zrilgq76ac1qcqhsnjqwjq42by-python3.13-langchain-anthropic-1.3.0-dist \
  /nix/store/14r78nn8jiank5ykyzdpxdjq112g4g6f-python3.13-langchain-aws-1.1.1 \
  /nix/store/61ax8qjrqk4i5f9j9zvyna1v51rp2l31-python3.13-langchain-aws-1.1.1-dist \
  /nix/store/nba25w8zdc7fdqbgxarnygbb7bk46vcd-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/3ql6myglysgwsk9sndc2ikzg6hxkrxlw-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/38bxjll5fc37bmy01gsyy7kg9ana3rls-python3.13-langchain-chroma-1.0.0 \
  /nix/store/i279kvjxf3021f8fy3g2wqsi1j58xjdz-python3.13-langchain-chroma-1.0.0-dist \
  /nix/store/s2w5k9w3nm32mppz23k8slsj382hrd5m-python3.13-langchain-classic-1.0.1 \
  /nix/store/pp7a8a18z6qfrg2y3dyqryz1qlc49xdv-python3.13-langchain-classic-1.0.1-dist \
  /nix/store/2dka8hlxf9r3grp7xhxwcx2fwr27f7kh-python3.13-langchain-community-0.4.1 \
  /nix/store/zrm3wqflkvjbl2ggjx7g9cyv6fc9gspf-python3.13-langchain-community-0.4.1-dist \
  /nix/store/y204d97m9srg4klwlj1g8f1ri94c3163-python3.13-langchain-core-1.2.5 \
  /nix/store/0ay05h0i7r65jcmkcsky45ldz271b2aw-python3.13-langchain-core-1.2.5-dist \
  /nix/store/jsbz93qfmbdwpva6wcnz4hq6lqsslmfq-python3.13-langchain-deepseek-1.0.1 \
  /nix/store/7n5i72yvd317s35lsirhvr0ljr7pnxa8-python3.13-langchain-deepseek-1.0.1-dist \
  /nix/store/fjzpfibxzlv5776q3sxrlf71hwh6942m-python3.13-langchain-experimental-0.4.0 \
  /nix/store/2r81fcy4fkjrivh486rp0nscz7xgn824-python3.13-langchain-experimental-0.4.0-dist \
  /nix/store/3g4y5gwcn6hsfs78pcixrmr0pyvn9px1-python3.13-langchain-fireworks-1.1.0 \
  /nix/store/6v7yx790ps1526y2q4ll5dvggl26mf5i-python3.13-langchain-fireworks-1.1.0-dist \
  /nix/store/ww9km36zw5lhb1sw35dvhfz4cw5cp78h-python3.13-langchain-google-genai-4.1.1 \
  /nix/store/9brdz5lpv0wq1dggimpz28kx6jyrf0c1-python3.13-langchain-google-genai-4.1.1-dist \
  /nix/store/3fphkdgx1n5qhvc0r71r6y8h7wpr4mh4-python3.13-langchain-groq-1.1.1 \
  /nix/store/y1ikiafpc5wajs3lz1zdqjparw4grb40-python3.13-langchain-groq-1.1.1-dist \
  /nix/store/pnjam2kibxfr0nij9m2j3qyw53gq26hi-python3.13-langchain-huggingface-1.2.0 \
  /nix/store/rx5bnr220705p4cbrzxa9xgv5as0syga-python3.13-langchain-huggingface-1.2.0-dist \
  /nix/store/vhqllq8rph6pah4nddr6sxq1sawcxnsi-python3.13-langchain-mistralai-1.1.1 \
  /nix/store/q23i9pfkxwm24n2n0nlmkppca3brb3xd-python3.13-langchain-mistralai-1.1.1-dist \
  /nix/store/dbyc9d89zwmipr0nyfpwsc32aqmm9ccl-python3.13-langchain-mongodb-0.8.0 \
  /nix/store/hbxdps1dylcsag610s4n77c352a777g2-python3.13-langchain-mongodb-0.8.0-dist \
  /nix/store/n3giqqab26hlf4bh9fmikx963v9kcyzm-python3.13-langchain-ollama-1.0.0 \
  /nix/store/riq7vr4baxjx1wqca4akgka3f3mj3ybb-python3.13-langchain-ollama-1.0.0-dist \
  /nix/store/zq29bpj8m46cqvpxf4q3481ar7yr6w23-python3.13-langchain-openai-1.1.6 \
  /nix/store/2mldzf3kkjbnin55ph8jzhj5zyf5cz0r-python3.13-langchain-openai-1.1.6-dist \
  /nix/store/yg0sc77cgdrbwx2ccpk2z7i9jmnavhjc-python3.13-langchain-perplexity-1.0.0 \
  /nix/store/pnqkm19r2nfym9f98pr3y7vgldk1by0l-python3.13-langchain-perplexity-1.0.0-dist \
  /nix/store/6nsqdhygwbbzlm6a1bkj1sxhl7h89b0l-python3.13-langchain-tests-1.1.2 \
  /nix/store/dn8gs9w98rayk10jsrlgmrqibhllh9ii-python3.13-langchain-tests-1.1.2-dist \
  /nix/store/78pvhb7nhi0gn9hjrc9r9dmhmb2qvcza-python3.13-langchain-text-splitters-1.1.0 \
  /nix/store/mabvalx3lrz8ajqgjalrhs78x57ayjb3-python3.13-langchain-text-splitters-1.1.0-dist \
  /nix/store/08isjw499frdr4gba07rfh2cvghbhsma-python3.13-langchain-xai-1.1.0 \
  /nix/store/6j3r87svrafhv25zjdi5m3yffgr2bwng-python3.13-langchain-xai-1.1.0-dist \
  /nix/store/3z6mk97sgghhagkx8cvnilyyy2zvrx2h-python3.13-langchain-1.2.0-dist \
  /nix/store/d24bz31nzygrzp822knjp98avkxq1yam-python3.13-langgraph-1.0.5 \
  /nix/store/4xr54gxnghw2cwsnqpj2zlc96by5s1sb-python3.13-langgraph-checkpoint-3.0.0 \
  /nix/store/fkmj5hrxg3arc5d2p9yp8kgssbapa5qa-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/w573b4rgymvdbrsaz2n76f7bkg953qfg-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/v5chd42v0ckww5zb80xk8whjfgpy05pd-python3.13-langgraph-checkpoint-postgres-3.0.0 \
  /nix/store/0yk8qfvhrva38r52g6wh6jr83n27372k-python3.13-langgraph-checkpoint-postgres-3.0.0-dist \
  /nix/store/2smz4sbqw3q6s2biaz2yn06ydvp2ksdz-python3.13-langgraph-checkpoint-sqlite-3.0.0 \
  /nix/store/c2b9f1n66fgxj683gr91x7029isa8xp3-python3.13-langgraph-checkpoint-sqlite-3.0.0-dist \
  /nix/store/78pv8ggjli0g1556h9qbsx3mx1722724-python3.13-langgraph-checkpoint-3.0.0-dist \
  /nix/store/hz0ml02dpjyjsagahlpbsbyyl81s27r5-python3.13-langgraph-prebuilt-1.0.5 \
  /nix/store/f77wlynshfk837lnfjd426q5cnx98xc7-python3.13-langgraph-prebuilt-1.0.5-dist \
  /nix/store/6m5lq1zwf2rdjcra34n344c416abg9p6-python3.13-langgraph-runtime-inmem-0.18.0 \
  /nix/store/z28vp4i885lfmzd8masdbk1h9npjdfl2-python3.13-langgraph-runtime-inmem-0.18.0-dist \
  /nix/store/5i7xjbcssgbslgf9934b82rk6v45h1sr-python3.13-langgraph-sdk-0.3.1 \
  /nix/store/zx7cgmh6zx40gdiflkbfyz2fwpq9ixzx-python3.13-langgraph-sdk-0.3.1-dist \
  /nix/store/hagvkca5nfc3bi8qnzlfppcmjjzkmlgs-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/aq74m2i59sfib8xhqr6x70j68ypxhnx3-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/fzpx94bpjpd1y0vvw29mqa5zay0ixr9v-python3.13-langgraph-1.0.5-dist \
  /nix/store/pznyp1jsirfa0hjp68cqhjn24ib30l64-python3.13-langsmith-0.4.41 \
  /nix/store/y55lmly5rz2zkmmdi7zx3w8civn0lh03-python3.13-langsmith-0.4.41-dist \
  /nix/store/qwfrxlyg0ffaqq4mwgdza8j9wrrb9jzi-python3.13-llama-index-0.14.8 \
  /nix/store/bzm7yw1z3s5rvrk0zm85lzi1mgsz87v4-python3.13-llama-index-cli-0.5.3 \
  /nix/store/plv3d655b9gz6gr22jbkp37zw1lvlfq2-python3.13-llama-index-cli-0.5.3-dist \
  /nix/store/z81jqfx30zpwkcmbqjq4px2f7s49axpw-python3.13-llama-index-vector-stores-chroma-0.5.3 \
  /nix/store/8bnskyyzsvn4yqphlq181m5ab9g8z3zx-python3.13-llama-index-vector-stores-chroma-0.5.3-dist \
  /nix/store/rmmal9v459x86kzrv7rn20g8f38a5n8i-python3.13-llama-index-0.14.8-dist \
  /nix/store/wp0a2mmn9xr1spbg5ry4s9gnrfnp7gw0-python3.13-llm-anthropic-0.20 \
  /nix/store/x0lcq29piib15py73h6xv75244bgzdax-python3.13-llm-anthropic-0.20-dist \
  /nix/store/ifryh47wk7dpdvm1bckavb029nlwx0lh-python3.13-llm-groq-0.9 \
  /nix/store/6xlpny95wi7cddhlar5pbf14mi607bb2-python3.13-llm-groq-0.9-dist \
  /nix/store/07wcyywca3cs186kn0p857b9wzig8509-python3.13-markitdown-0.1.3 \
  /nix/store/mnznb47qq7avy8ks4yvmnmnj27k3k2lw-python3.13-markitdown-0.1.3-dist \
  /nix/store/2rjz83fqda69g5hziik93syagsfnffyi-python3.13-mlflow-3.3.1 \
  /nix/store/567dlnivbmsrvzghm96ywihyj82c58k5-python3.13-mlflow-3.3.1-dist \
  /nix/store/8b0k88kas8rw220nb3s5b5i87a73gnil-python3.13-mmcv-2.2.0 \
  /nix/store/4rg9j0dzrsin12img413kqaf2zspf00l-python3.13-mmcv-2.2.0-dist \
  /nix/store/wdk567542k8l7msayw3wj8xlp02gnmsz-python3.13-mmengine-0.10.7 \
  /nix/store/5wj7jmb8nizc0qxd2sqpacc7xmhq3g8p-python3.13-mmengine-0.10.7-dist \
  /nix/store/493yp9hg7sx7r60an6i6454n4bbf45dd-python3.13-outlines-1.2.3 \
  /nix/store/4lszyp9zi4vnxybmr5f4sij084pm3llq-python3.13-outlines-1.2.3-dist \
  /nix/store/kr9calpqdkk445pbqsrbd45jcvcnp3qj-python3.13-ploomber-core-0.2.27 \
  /nix/store/9rh0j6w39g1s9qpma7iwjwvzslxknik1-python3.13-ploomber-core-0.2.27-dist \
  /nix/store/0h0v4dj40k11fgy5yp2bkxrf6p5p3dj2-python3.13-ploomber-extension-0.1.1 \
  /nix/store/adddja86803yq103xm3pc2bfl8zjvv1y-python3.13-ploomber-extension-0.1.1-dist \
  /nix/store/xrrj9nxww30aqc9x3pzpmjqgpvgl2kay-python3.13-posthog-6.7.0 \
  /nix/store/ppvqz5kl77996w82rxqgddsv9x2bg7dp-python3.13-posthog-6.7.0-dist \
  /nix/store/w5v87af8ywr71adhhdipbvnqrjiz62fh-python3.13-pymongo-search-utils-0.1.0 \
  /nix/store/6av1k9q02x62sb8fwq2wp4aqq44ackmd-python3.13-pymongo-search-utils-0.1.0-dist \
  /nix/store/2lr00q75irwvs0kww2p83bkg8jnn05s0-python3.13-pypasser-0.0.5 \
  /nix/store/k65ddrbra1g6y7zdfnyqnmragwlcyghw-python3.13-pypasser-0.0.5-dist \
  /nix/store/2i0l6nmi986zx0bzpq99ai23sp2qzdp4-python3.13-sagemaker-mlflow-0.1.1 \
  /nix/store/xkif609iln85mshcnv0ss6lwjm0cgps8-python3.13-sagemaker-mlflow-0.1.1-dist \
  /nix/store/3syla1ipb2z88542sq8xjfrwq06ylyjg-python3.13-shiny-1.5.0 \
  /nix/store/byiz79dswhbppaxmwx1by9q9gmqdhr30-python3.13-shiny-1.5.0-dist \
  /nix/store/yzl1n7jp04jysa4zbswrxqlalghaq87g-python3.13-speechrecognition-3.14.3 \
  /nix/store/xs2ghfgxvff7xhzblkm0xniagqs4ibdd-python3.13-speechrecognition-3.14.3-dist \
  /nix/store/70x7br18bl29sbjhi30j8k8lrbdlsq6g-python3.13-tami4edgeapi-3.0 \
  /nix/store/3nmcv5jjfh72mmybg4b2d9ryjhci5j75-python3.13-tami4edgeapi-3.0-dist \
  /nix/store/hdjawk79j5s4frhpvxwm4xfvs1yp9332-python3.13-uuid-utils-0.12.0 \
  /nix/store/jc7y4ff04xxvcqq3wgq3da0188li3cw3-python3.13-uuid-utils-0.12.0-dist \
  /nix/store/97db7zwh1sz0apdqaxqgpqhxkl0hg2nb-seagoat-1.0.26 \
  /nix/store/hs81pcc5rkc5qb4bpia5ax60hw9s39sb-seagoat-1.0.26-dist \
  /nix/store/rzhm15x5f8zg92xrg9g1jj4xwyfg2g02-shell-gpt-1.4.5 \
  /nix/store/y8ykz6a8bwb8vgxn31rwmb82l5r48rcs-shell-gpt-1.4.5-dist \
  /nix/store/mc9lv0birmxfgk0jpw6g1xabgqk9byi5-tftui-0.13.5 \
  /nix/store/ppzs32pidb8v45zyh2fl1cwa9fj56g1w-tftui-0.13.5-dist \
  /nix/store/50iy60ap28qja0rf7wysdb3wjpmxsq3g-vectorcode-0.7.19 \
  /nix/store/0g6nmiwkwx14pzbl5ibi6d217x12rcnm-vectorcode-0.7.19-dist \
  /nix/store/6fzdvycr0fiz39fl8gl4y1xn426nigg1-vimplugin-vectorcode.nvim-0.7.19
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.google_generative_ai_conversation

  :white_check_mark: 320 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- alpaca
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- gnome-frog
- gpt-cli
- gpt-cli.dist
- home-assistant-component-tests.anthropic
- home-assistant-component-tests.tami4
- lacus
- lacus.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mcp-nixos
- mcp-nixos.dist
- mlflow-server
- mlflow-server.dist
- newelle
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.anthropic
- python312Packages.anthropic.dist
- python312Packages.chatlas
- python312Packages.chatlas.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.google-genai
- python312Packages.google-genai.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.groq
- python312Packages.groq.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.jupysql
- python312Packages.jupysql-plugin
- python312Packages.jupysql-plugin.dist
- python312Packages.jupysql.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph-sdk
- python312Packages.langgraph-sdk.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python312Packages.llm-groq
- python312Packages.llm-groq.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.ploomber-core
- python312Packages.ploomber-core.dist
- python312Packages.ploomber-extension
- python312Packages.ploomber-extension.dist
- python312Packages.posthog
- python312Packages.posthog.dist
- python312Packages.pymongo-search-utils
- python312Packages.pymongo-search-utils.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python312Packages.uuid-utils
- python312Packages.uuid-utils.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.anthropic
- python313Packages.anthropic.dist
- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.groq
- python313Packages.groq.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.llm-groq
- python313Packages.llm-groq.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.pymongo-search-utils
- python313Packages.pymongo-search-utils.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.uuid-utils
- python313Packages.uuid-utils.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- seagoat
- seagoat.dist
- shell-gpt
- shell-gpt.dist
- tftui
- tftui.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

home-assistant-component-tests.google_generative_ai_conversation
<pre>2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.tts:entity_platform.py:436 Setting up google_generative_ai_conversation.tts
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new tts.google_generative_ai_conversation entity: tts.google_ai_tts
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.ai_task:entity_platform.py:436 Setting up google_generative_ai_conversation.ai_task
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.conversation:entity_platform.py:436 Setting up google_generative_ai_conversation.conversation
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.stt:entity_platform.py:436 Setting up google_generative_ai_conversation.stt
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.tts:entity_platform.py:436 Setting up google_generative_ai_conversation.tts
=============================== warnings summary ===============================
tests/components/google_generative_ai_conversation/test_config_flow.py: 12 warnings
tests/components/google_generative_ai_conversation/test_diagnostics.py: 1 warning
  /nix/store/8gxllk3w4803mgdqj465na836i39vnqr-python3.13-google-genai-1.54.0/lib/python3.13/site-packages/google/genai/_api_client.py:744: DeprecationWarning: Inheritance class AiohttpClientSession from ClientSession is discouraged
    class AiohttpClientSession(aiohttp.ClientSession):  # type: ignore[misc]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
6 snapshots passed. 1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/google_generative_ai_conversation/test_conversation.py::test_function_call - AssertionError: assert {&#x27;code_execut...l&#x27;: None, ...} == {&#x27;code_execut...l&#x27;...
============ 1 failed, 104 passed, 13 warnings in 69.16s (0:01:09) =============</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.google_generative_ai_conversation

  :white_check_mark: 300 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- gnome-frog
- gpt-cli
- gpt-cli.dist
- home-assistant-component-tests.anthropic
- home-assistant-component-tests.tami4
- lacus
- lacus.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mcp-nixos
- mcp-nixos.dist
- mlflow-server
- mlflow-server.dist
- newelle
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.anthropic
- python312Packages.anthropic.dist
- python312Packages.chatlas
- python312Packages.chatlas.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.google-genai
- python312Packages.google-genai.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.groq
- python312Packages.groq.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.jupysql
- python312Packages.jupysql-plugin
- python312Packages.jupysql-plugin.dist
- python312Packages.jupysql.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph-sdk
- python312Packages.langgraph-sdk.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python312Packages.llm-groq
- python312Packages.llm-groq.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.ploomber-core
- python312Packages.ploomber-core.dist
- python312Packages.ploomber-extension
- python312Packages.ploomber-extension.dist
- python312Packages.posthog
- python312Packages.posthog.dist
- python312Packages.pymongo-search-utils
- python312Packages.pymongo-search-utils.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python312Packages.uuid-utils
- python312Packages.uuid-utils.dist
- python313Packages.anthropic
- python313Packages.anthropic.dist
- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.groq
- python313Packages.groq.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.llm-groq
- python313Packages.llm-groq.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.pymongo-search-utils
- python313Packages.pymongo-search-utils.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.uuid-utils
- python313Packages.uuid-utils.dist
- seagoat
- seagoat.dist
- shell-gpt
- shell-gpt.dist
- tftui
- tftui.dist

---

Error logs: `aarch64-linux`

home-assistant-component-tests.google_generative_ai_conversation
<pre>2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.tts:entity_platform.py:436 Setting up google_generative_ai_conversation.tts
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new tts.google_generative_ai_conversation entity: tts.google_ai_tts
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.ai_task:entity_platform.py:436 Setting up google_generative_ai_conversation.ai_task
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.conversation:entity_platform.py:436 Setting up google_generative_ai_conversation.conversation
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.stt:entity_platform.py:436 Setting up google_generative_ai_conversation.stt
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.tts:entity_platform.py:436 Setting up google_generative_ai_conversation.tts
=============================== warnings summary ===============================
tests/components/google_generative_ai_conversation/test_config_flow.py: 12 warnings
tests/components/google_generative_ai_conversation/test_diagnostics.py: 1 warning
  /nix/store/5mdrsf4w6cinfyvyvs58mai7qq3gnq11-python3.13-google-genai-1.54.0/lib/python3.13/site-packages/google/genai/_api_client.py:744: DeprecationWarning: Inheritance class AiohttpClientSession from ClientSession is discouraged
    class AiohttpClientSession(aiohttp.ClientSession):  # type: ignore[misc]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
6 snapshots passed. 1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/google_generative_ai_conversation/test_conversation.py::test_function_call - AssertionError: assert {&#x27;code_execut...l&#x27;: None, ...} == {&#x27;code_execut...l&#x27;...
============ 1 failed, 104 passed, 13 warnings in 94.53s (0:01:34) =============</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 24 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- python312Packages.chatlas
- python312Packages.chatlas.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 267 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- gpt-cli
- gpt-cli.dist
- lacus
- lacus.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mcp-nixos
- mcp-nixos.dist
- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.anthropic
- python312Packages.anthropic.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.google-genai
- python312Packages.google-genai.dist
- python312Packages.groq
- python312Packages.groq.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.jupysql
- python312Packages.jupysql-plugin
- python312Packages.jupysql-plugin.dist
- python312Packages.jupysql.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph-sdk
- python312Packages.langgraph-sdk.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python312Packages.llm-groq
- python312Packages.llm-groq.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.ploomber-core
- python312Packages.ploomber-core.dist
- python312Packages.ploomber-extension
- python312Packages.ploomber-extension.dist
- python312Packages.posthog
- python312Packages.posthog.dist
- python312Packages.pymongo-search-utils
- python312Packages.pymongo-search-utils.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.uuid-utils
- python312Packages.uuid-utils.dist
- python313Packages.anthropic
- python313Packages.anthropic.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.groq
- python313Packages.groq.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.llm-groq
- python313Packages.llm-groq.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.pymongo-search-utils
- python313Packages.pymongo-search-utils.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.uuid-utils
- python313Packages.uuid-utils.dist
- seagoat
- seagoat.dist
- shell-gpt
- shell-gpt.dist
- tftui
- tftui.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

python312Packages.chatlas
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/test_batch_chat.py --ignore-glob=tests/test_content.py --ignore-glob=tests/test_provider_anthropic.py --ignore-glob=tests/test_provider_azure.py --ignore-glob=tests/test_provider_databricks.py --ignore-glob=tests/test_provider_google.py --ignore-glob=tests/test_provider_openai.py --ignore-glob=tests/test_provider_snowflake.py --ignore-glob=tests/test_register_tool_models.py -k not\ \(test_async_tool_yielding_multiple_results\)\ and\ not\ \(test_basic_export\)\ and\ not\ \(test_basic_repr\)\ and\ not\ \(test_basic_str\)\ and\ not\ \(test_chat_callbacks\)\ and\ not\ \(test_chat_structured\)\ and\ not\ \(test_chat_structured_async\)\ and\ not\ \(test_chat_tool_request_reject\)\ and\ not\ \(test_chat_tool_request_reject2\)\ and\ not\ \(test_compute_cost\)\ and\ not\ \(test_content_tool_request_serializable\)\ and\ not\ \(test_cross_provider_compatibility\)\ and\ not\ \(test_deepcopy_chat\)\ and\ not\ \(test_get_token_prices\)\ and\ not\ \(test_get_tools_after_registration\)\ and\ not\ \(test_get_tools_empty\)\ and\ not\ \(test_google_provider_model_params\)\ and\ not\ \(test_google_provider_parameter_mapping\)\ and\ not\ \(test_invoke_tool_returns_tool_result\)\ and\ not\ \(test_json_serialize\)\ and\ not\ \(test_last_turn_retrieval\)\ and\ not\ \(test_model_params_integration_with_provider\)\ and\ not\ \(test_model_params_kwargs_priority\)\ and\ not\ \(test_model_params_preserved_across_calls\)\ and\ not\ \(test_modify_system_prompt\)\ and\ not\ \(test_old_style_tool_invocation_still_works\)\ and\ not\ \(test_parameter_validation_edge_cases\)\ and\ not\ \(test_provider_parameter_differences\)\ and\ not\ \(test_register_tool\)\ and\ not\ \(test_register_tool_duplicate_name_error\)\ and\ not\ \(test_register_tool_force_overwrite\)\ and\ not\ \(test_register_tool_instance_basic\)\ and\ not\ \(test_register_tool_instance_force_overwrite\)\ and\ not\ \(test_register_tool_instance_with_custom_name\)\ and\ not\ \(test_register_tool_instance_with_model_override\)\ and\ not\ \(test_register_tool_with_complex_parameters\)\ and\ not\ \(test_register_tool_with_custom_name\)\ and\ not\ \(test_register_tool_with_same_name_different_function\)\ and\ not\ \(test_set_model_params_all_parameters\)\ and\ not\ \(test_set_model_params_basic\)\ and\ not\ \(test_set_model_params_empty_call\)\ and\ not\ \(test_set_model_params_incremental_updates\)\ and\ not\ \(test_set_model_params_invalid_temperature\)\ and\ not\ \(test_set_model_params_invalid_top_p\)\ and\ not\ \(test_set_model_params_kwargs\)\ and\ not\ \(test_set_model_params_kwargs_replacement\)\ and\ not\ \(test_set_model_params_missing_values\)\ and\ not\ \(test_set_model_params_multiple_unsupported\)\ and\ not\ \(test_set_model_params_none_reset\)\ and\ not\ \(test_set_model_params_reset_specific_param\)\ and\ not\ \(test_set_model_params_type_validation\)\ and\ not\ \(test_set_model_params_unsupported_parameter\)\ and\ not\ \(test_set_model_params_updates_existing\)\ and\ not\ \(test_set_model_params_with_stop_sequences\)\ and\ not\ \(test_set_tools_mixed\)\ and\ not\ \(test_set_tools_replaces_existing\)\ and\ not\ \(test_set_tools_with_functions\)\ and\ not\ \(test_set_tools_with_tool_objects\)\ and\ not\ \(test_simple_async_batch_chat\)\ and\ not\ \(test_simple_batch_chat\)\ and\ not\ \(test_simple_streaming_chat\)\ and\ not\ \(test_simple_streaming_chat_async\)\ and\ not\ \(test_supported_model_params_openai\)\ and\ not\ \(test_system_prompt_retrieval\)\ and\ not\ \(test_token_count_method\)\ and\ not\ \(test_tokens_method\)\ and\ not\ \(test_tool_custom_result\)\ and\ not\ \(test_tool_yielding_content_tool_results\)\ and\ not\ \(test_tool_yielding_multiple_results\)\ and\ not\ \(test_tool_yielding_single_result_still_works\)\ and\ not\ \(test_tool_yielding_with_error\)\ and\ not\ \(test_translate_model_params_openai\)\ and\ not\ \(test_unknown_tool_error_format_updated\)
============================= test session starts ==============================
platform darwin -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/build/nix-27685-3571197656/source
configfile: pytest.ini
plugins: anyio-4.11.0, asyncio-1.2.0, snapshot-0.9.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collecting ...
collecting 41 items
collecting 60 items
collecting 77 items / 2 skipped
collected 168 items / 75 deselected / 10 skipped / 93 selected

tests/test_auto.py ........s............                                 [ 22%]
tests/test_callbacks.py ..                                               [ 24%]
tests/test_chat.py .                                                     [ 25%]
tests/test_content_html.py ............                                  [ 38%]
tests/test_content_image.py ..../nix/store/6iczh6hinaxbhwqdgm2097mshfrs2w4m-pytest-check-hook/nix-support/setup-hook: line 23: 30860 Trace/BPT trap: 5          /nix/store/76akvl2rr9dir78h8s4cr9dlzrhdkhpr-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python312Packages.torchtune
<pre>stripping (with command strip and flags -S) in  /nix/store/xzrsd75s3zbh4j6i4fxclldk6i2kybsm-python3.12-torchtune-0.6.1/lib /nix/store/xzrsd75s3zbh4j6i4fxclldk6i2kybsm-python3.12-torchtune-0.6.1/bin
checking for references to /nix/build/nix-27685-3571197657/ in /nix/store/qpivff5k9311g107pljjfa2n21yn8lzn-python3.12-torchtune-0.6.1-dist...
patching script interpreter paths in /nix/store/qpivff5k9311g107pljjfa2n21yn8lzn-python3.12-torchtune-0.6.1-dist
Rewriting #!/nix/store/76akvl2rr9dir78h8s4cr9dlzrhdkhpr-python3-3.12.12/bin/python3.12 to #!/nix/store/76akvl2rr9dir78h8s4cr9dlzrhdkhpr-python3-3.12.12
wrapping `/nix/store/xzrsd75s3zbh4j6i4fxclldk6i2kybsm-python3.12-torchtune-0.6.1/bin/tune&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torchtune
W0102 22:06:13.459000 34300 torch/distributed/elastic/multiprocessing/redirects.py:29] NOTE: Redirects are currently not supported in Windows or MacOs.
/nix/store/h67pqa7wkk89vhhgn366yxrmyz70p04z-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 34300 Segmentation fault: 11     ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/76akvl2rr9dir78h8s4cr9dlzrhdkhpr-python3-3.12.12/bin/python3.12 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python313Packages.chatlas
<pre>platform darwin -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/build/nix-27685-3571197655/source
configfile: pytest.ini
plugins: anyio-4.11.0, asyncio-1.2.0, snapshot-0.9.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collecting ...
collecting 0 items
collecting 41 items
collecting 60 items
collecting 75 items
collecting 77 items / 2 skipped
collecting 109 items / 9 skipped
collecting 118 items / 10 skipped
collected 168 items / 75 deselected / 10 skipped / 93 selected

tests/test_auto.py ........s............                                 [ 22%]
tests/test_callbacks.py ..                                               [ 24%]
tests/test_chat.py .                                                     [ 25%]
tests/test_content_html.py ............                                  [ 38%]
tests/test_content_image.py ..../nix/store/cjk8g8cs1b4lrzg4bfb0m2185j3iw39q-pytest-check-hook/nix-support/setup-hook: line 23: 29990 Trace/BPT trap: 5          /nix/store/bb2dww8j5afza69c8drndbxcz6b1cf2v-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.torchtune
<pre>stripping (with command strip and flags -S) in  /nix/store/3rgksm8yjbbrr4lcjkpvyr52lzx9xrnn-python3.13-torchtune-0.6.1/lib /nix/store/3rgksm8yjbbrr4lcjkpvyr52lzx9xrnn-python3.13-torchtune-0.6.1/bin
checking for references to /nix/build/nix-27685-3571197658/ in /nix/store/qww1mxw66ya9h0w9pd7k36062dvg2f5m-python3.13-torchtune-0.6.1-dist...
patching script interpreter paths in /nix/store/qww1mxw66ya9h0w9pd7k36062dvg2f5m-python3.13-torchtune-0.6.1-dist
Rewriting #!/nix/store/bb2dww8j5afza69c8drndbxcz6b1cf2v-python3-3.13.9/bin/python3.13 to #!/nix/store/bb2dww8j5afza69c8drndbxcz6b1cf2v-python3-3.13.9
wrapping `/nix/store/3rgksm8yjbbrr4lcjkpvyr52lzx9xrnn-python3.13-torchtune-0.6.1/bin/tune&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torchtune
W0102 22:06:13.316000 34289 torch/distributed/elastic/multiprocessing/redirects.py:29] NOTE: Redirects are currently not supported in Windows or MacOs.
/nix/store/yhclbx49l7db5miizflvhy4m794n6pwq-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 34289 Segmentation fault: 11     ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/bb2dww8j5afza69c8drndbxcz6b1cf2v-python3-3.13.9/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>
